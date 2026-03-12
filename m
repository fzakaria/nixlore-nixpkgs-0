From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgcc: turn off executable stack
Date: Thu, 12 Mar 2026 08:08:42 +0000
Message-ID: <497678.c4044786055@nixpkgs.nixlore.dev>
In-Reply-To: <497678@nixpkgs.nixlore.dev>
References: <497678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497678#issuecomment-4044786055
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume the commonly used libgcc is configured by `pkgs/development/compilers/gcc/common/libgcc.nix`, while your modified libgcc is only used when cross building. 
https://github.com/NixOS/nixpkgs/blob/b56913f716fc36c941c56a885ebc40b965cbaed8/pkgs/top-level/all-packages.nix#L6376-L6390
Therefore, this is currently a reasonable workaround.
