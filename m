From: "Indra55" <Indra55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bezel: init at 1.0.0
Date: Mon, 19 Oct 2026 03:53:04 +0000
Message-ID: <572577.rc4310176745@nixpkgs.nixlore.dev>
In-Reply-To: <572577.rc4306897661@nixpkgs.nixlore.dev>
References: <572577@nixpkgs.nixlore.dev> <572577.rc4306897661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572577#discussion_r4310176745
X-GitHub-Login: Indra55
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


Thanks for the suggestion. I’d prefer to remain the sole maintainer for now.
