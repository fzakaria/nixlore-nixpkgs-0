From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steelix: init at 25.07-unstable-2026-03-01
Date: Fri, 27 Feb 2026 02:12:18 +0000
Message-ID: <493073.rc2862147896@nixpkgs.nixlore.dev>
In-Reply-To: <493073.patch.cfd9484d38b6@nixpkgs.nixlore.dev>
References: <493073@nixpkgs.nixlore.dev> <493073.patch.cfd9484d38b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493073#discussion_r2862147896
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steelix/package.nix b/pkgs/by-name/st/steelix/package.nix
> @@ -0,0 +1,159 @@
> [...]
> +      };
> +    }
> +  ),
> +}:
> +
> +rustPlatform.buildRustPackage (
> +  finalAttrs:
> +  let

Maybe do something similar with `evil-helix` would be better here, i.e. setting `HELIX_DEFAULT_RUNTIME = helix.runtime;` and avoid copying the whole thing over.
