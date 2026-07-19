From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetube: 0.24.1 -> 0.25.0
Date: Sun, 19 Jul 2026 10:17:58 +0000
Message-ID: <542837.rc3610358980@nixpkgs.nixlore.dev>
In-Reply-To: <542837.patch.6dfe0a890fb2@nixpkgs.nixlore.dev>
References: <542837@nixpkgs.nixlore.dev> <542837.patch.6dfe0a890fb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542837#discussion_r3610358980
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freetube/package.nix b/pkgs/by-name/fr/freetube/package.nix
> @@ -17,18 +18,22 @@
> [...]
>      repo = "FreeTube";
>      tag = "v${finalAttrs.version}-beta";
> -    hash = "sha256-oo5ozdP3d82jY8OOYrt568MoSfPmwBoitdtgESiRMlE=";
> +    hash = "sha256-oXa+3BXLVDTaLUzt0imgTtZ4/NywibFzul/y0wymnWk=";
>    };
>  
> +  __structuredAttrs = true;
> +  strictDeps = true;

Thank you for adding these. They're always good to have.
