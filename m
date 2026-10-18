From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bezel: init at 1.0.0
Date: Sun, 18 Oct 2026 11:44:47 +0000
Message-ID: <572577.rc4306886430@nixpkgs.nixlore.dev>
In-Reply-To: <572577.patch.707a850c5391@nixpkgs.nixlore.dev>
References: <572577@nixpkgs.nixlore.dev> <572577.patch.707a850c5391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572577#discussion_r4306886430
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bezel/package.nix b/pkgs/by-name/be/bezel/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Linux daemon for configurable trackpad edge gestures";
> +    homepage = "https://github.com/Indra55/bezel";
> +    changelog = "https://github.com/Indra55/bezel/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.gpl3Plus;

This isn't obvious to me. The GPL v3 requires the explicit wording "or any later version". The text at the bottom of the README file implies that's the intent, but I'd much rather this be explicit because of the potential legal implications if we get it wrong.
