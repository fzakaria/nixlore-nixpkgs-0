From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bezel: init at 1.0.0
Date: Wed, 21 Oct 2026 19:23:11 +0000
Message-ID: <572577.rc4341004551@nixpkgs.nixlore.dev>
In-Reply-To: <572577.rc4306886430@nixpkgs.nixlore.dev>
References: <572577@nixpkgs.nixlore.dev> <572577.rc4306886430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572577#discussion_r4341004551
X-GitHub-Login: evanwporter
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

I don’t mean to be rude but if the upstream developer (@Indra55) decided to pursue legal action because this was distributed under the wrong license then wouldn’t they be pursuing legal action against themselves as the person who packaged it
