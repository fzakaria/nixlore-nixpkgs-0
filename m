From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] xtb: init at 6.7.1
Date: Mon, 22 Jun 2026 11:53:18 +0000
Message-ID: <530405.rc3451967189@nixpkgs.nixlore.dev>
In-Reply-To: <530405.patch.fdbf749ab66e@nixpkgs.nixlore.dev>
References: <530405@nixpkgs.nixlore.dev> <530405.patch.fdbf749ab66e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530405#discussion_r3451967189
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xt/xtb/package.nix b/pkgs/by-name/xt/xtb/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +  };
> +
> +  meta = {
> +    description = "Semiempirical Extended Tight-Binding Program Package";
> +    homepage = "https://github.com/grimme-lab/xtb";
> +    # changelog = "https://github.com/grimme-lab/xtb/releases/tag/${finalAttrs.src.tag}";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ GaetanLepage ];

If you wish, add me as maintainer. I've had xTB as package for a long time in NixOS-QChem https://github.com/Nix-QChem/NixOS-QChem/blob/master/pkgs/by-name/xtb/package.nix
