From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nimble: 0.20.1 -> 0.24.1
Date: Wed, 22 Jul 2026 19:44:35 +0000
Message-ID: <542689.rc3633302898@nixpkgs.nixlore.dev>
In-Reply-To: <542689.rc3633295089@nixpkgs.nixlore.dev>
References: <542689@nixpkgs.nixlore.dev> <542689.rc3633295089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542689#discussion_r3633302898
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nimble/package.nix b/pkgs/by-name/ni/nimble/package.nix
> @@ -1,48 +1,54 @@
> [...]
> -      mainProgram = "nimble";
> -      teams = [ lib.teams.nim ];
> -    };
> -  }
> -)
> +  openssl,
> +  nim,
> +  useSystemNim ? true,

we can call it something else, I'm not attached to the naming btw
