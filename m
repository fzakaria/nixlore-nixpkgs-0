From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bezel: init at 1.0.0
Date: Sun, 18 Oct 2026 11:48:37 +0000
Message-ID: <572577.rc4306897661@nixpkgs.nixlore.dev>
In-Reply-To: <572577.patch.707a850c5391@nixpkgs.nixlore.dev>
References: <572577@nixpkgs.nixlore.dev> <572577.patch.707a850c5391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572577#discussion_r4306897661
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bezel/package.nix b/pkgs/by-name/be/bezel/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Linux daemon for configurable trackpad edge gestures";
> +    homepage = "https://github.com/Indra55/bezel";
> +    changelog = "https://github.com/Indra55/bezel/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = [ lib.maintainers.Indra55 ];

(Not blocking) Given they added themselves as a maintainer in #534821, I'd be inclined to add @yzhou216 as co-maintainer here.
