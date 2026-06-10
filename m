From: "randoneering" <randoneering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bobby: init at 50.0.2
Date: Wed, 10 Jun 2026 22:44:23 +0000
Message-ID: <530420.rc3392031752@nixpkgs.nixlore.dev>
In-Reply-To: <530420.patch.08cae25447ef@nixpkgs.nixlore.dev>
References: <530420@nixpkgs.nixlore.dev> <530420.patch.08cae25447ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530420#discussion_r3392031752
X-GitHub-Login: randoneering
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

More of a nitpick (maybe?) but I would just suggest adding "Gnome based app to browse SQLite files"?
