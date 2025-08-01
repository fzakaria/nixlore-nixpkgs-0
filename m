From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exegol: 4.3.11 -> 5.1.1
Date: Fri, 01 Aug 2025 16:06:52 +0000
Message-ID: <430154.rc2248349488@nixpkgs.nixlore.dev>
In-Reply-To: <430154@nixpkgs.nixlore.dev>
References: <430154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430154#discussion_r2248349488
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -547,6 +547,13 @@ lib.mapAttrs mkLicense (
> [...]
>      };
>  
> +    exegol = {
> +      fullName = "Exegol Software License (ESL) - Version 1.0";
> +      url = "https://docs.exegol.com/legal/software-license";
> +      free = false;
> +      redistributable = false;
> +    };

Might make more sense to inline this in the package given it's only ever going to be used in one place.
