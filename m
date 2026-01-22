From: "aster-void" <aster-void@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: use native distribution
Date: Thu, 22 Jan 2026 09:01:49 +0000
Message-ID: <482591.rc2715952021@nixpkgs.nixlore.dev>
In-Reply-To: <482591.rc2715941528@nixpkgs.nixlore.dev>
References: <482591@nixpkgs.nixlore.dev> <482591.rc2715941528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482591#discussion_r2715952021
X-GitHub-Login: aster-void
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/claude-code/package.nix b/pkgs/by-name/cl/claude-code/package.nix
> @@ -5,60 +5,44 @@
> [...]
> -          ]
> -          # the following packages are required for the sandbox to work (Linux only)
> -          ++ lib.optionals stdenv.hostPlatform.isLinux [
> -            bubblewrap
> -            socat
> -          ]
> -        )
> -      }

I checked it on my machine and it worked without those - maybe that was because I have them installed on system. Imma try again in pure shell.
