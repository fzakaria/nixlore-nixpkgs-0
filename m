From: "n0pl4c3" <n0pl4c3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ankiAddons.advanced-browser: init at 4.4
Date: Mon, 29 Dec 2025 11:19:26 +0000
Message-ID: <474888.rc2650755263@nixpkgs.nixlore.dev>
In-Reply-To: <474888.rc2649973912@nixpkgs.nixlore.dev>
References: <474888@nixpkgs.nixlore.dev> <474888.rc2649973912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474888#discussion_r2650755263
X-GitHub-Login: n0pl4c3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anki/addons/advanced-browser/default.nix b/pkgs/by-name/an/anki/addons/advanced-browser/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    repo = "advanced-browser";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-w2YeFHk0M2LFkyf93cy+PExTd93nu0Mk3CDGD9uu2bk=";
> +  };
> +  sourceRoot = "${finalAttrs.src.name}";
> +  passthru.updateScript = nix-update-script { };
> +  meta = {
> +    description = "Advanced Browser is an Anki add-on that adds more features to the browser. It allows you to add a variety of new, sortable columns to the card browser.";

Seems I missed that, my bad. Applied, but slightly rephrased to focus that it really just adds more columns to sort by, while still staying at a concise word count.
