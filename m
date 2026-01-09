From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netgen-vlsi: init at 1.5.314
Date: Fri, 09 Jan 2026 14:44:05 +0000
Message-ID: <477797.c3729198734@nixpkgs.nixlore.dev>
In-Reply-To: <477797@nixpkgs.nixlore.dev>
References: <477797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477797#issuecomment-3729198734
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any reason why aarch64-darwin and x86_64-darwin aren't in supported platforms?
> 
> EDIT: Builds fine on aarch64-darwin incidentally: `NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1 nix-build -A netgen-vlsi`

I removed the restriction to Linux.
