From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter: set pname
Date: Thu, 05 Feb 2026 21:07:14 +0000
Message-ID: <486680.c3856209221@nixpkgs.nixlore.dev>
In-Reply-To: <486680@nixpkgs.nixlore.dev>
References: <486680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486680#issuecomment-3856209221
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can the `-wrapped` suffix be removed? I don't think it really serves a purpose anymore, but I could be wrong.
> 
> https://github.com/NixOS/nixpkgs/blob/4bafb8bad75fa5c1b6ec11419ce06599e54ab9cf/pkgs/development/compilers/flutter/wrapper.nix#L146-L148

Ideally yes, indication of what a wrapped package should be done via a better mechanism like having an `unwrapped` attribute which passes the unwrapped derivation.
