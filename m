From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-vmr: correct the broken platform entry
Date: Mon, 17 Nov 2025 03:43:16 +0000
Message-ID: <462215.c3539832078@nixpkgs.nixlore.dev>
In-Reply-To: <462215@nixpkgs.nixlore.dev>
References: <462215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462215#issuecomment-3539832078
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe I got the terminology wrong, but it's definitely x86_64 that was broken.  All the nix builders are native aarch64, and we were having trouble with x86_64 builds on them.
