From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdscript-formatter: init at 0.14.0
Date: Sun, 19 Oct 2025 08:15:59 +0000
Message-ID: <445935.rc2442918163@nixpkgs.nixlore.dev>
In-Reply-To: <445935.patch.a60f412cc6d8@nixpkgs.nixlore.dev>
References: <445935@nixpkgs.nixlore.dev> <445935.patch.a60f412cc6d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445935#discussion_r2442918163
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gd/gdscript-formatter/package.nix b/pkgs/by-name/gd/gdscript-formatter/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  version = "0.14.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "GDQuest";
> +    repo = "GDScript-formatter";
> +    tag = finalAttrs.version;
> +    hash = "sha256-cY6Ow1f8o40M9/knneAod8ABj7ObQAkzs3yODMpkCxQ=";
> +    deepClone = true;

Can you add a comment explaining why `deepClone` is necessary here please?
