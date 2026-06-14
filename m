From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bobby: init at 50.0.2
Date: Sun, 14 Jun 2026 21:42:06 +0000
Message-ID: <530420.rc3410305583@nixpkgs.nixlore.dev>
In-Reply-To: <530420.rc3410180874@nixpkgs.nixlore.dev>
References: <530420@nixpkgs.nixlore.dev> <530420.rc3410180874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530420#discussion_r3410305583
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bobby/package.nix b/pkgs/by-name/bo/bobby/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +
> +  meta = {
> +    changelog = "https://github.com/hbons/Bobby/blob/${finalAttrs.src.tag}/data/studio.planetpeanut.Bobby.metainfo.xml";

I asked @hbons about it, he said the contents are only rendered

> [...] on the Flathub page, but that’s just the latest release. not planning on having another copy...

So I'd say it's the best we've got to this point.
But we could omit it, if you think it's not helping?
