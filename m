From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bobby: init at 50.0.2
Date: Thu, 11 Jun 2026 06:25:18 +0000
Message-ID: <530420.rc3393747348@nixpkgs.nixlore.dev>
In-Reply-To: <530420.rc3392031752@nixpkgs.nixlore.dev>
References: <530420@nixpkgs.nixlore.dev> <530420.rc3392031752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530420#discussion_r3393747348
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bobby/package.nix b/pkgs/by-name/bo/bobby/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +
> +  meta = {
> +    changelog = "https://github.com/hbons/Bobby/blob/${finalAttrs.src.tag}/data/studio.planetpeanut.Bobby.metainfo.xml";
> +    description = "Browse SQLite files";

Currently matches https://github.com/hbons/Bobby/blob/main/Bobby.doap#L10C28-L10C47
