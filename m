From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.trackio: init at 0.26.0
Date: Tue, 09 Jun 2026 18:48:25 +0000
Message-ID: <529960.rc3383064775@nixpkgs.nixlore.dev>
In-Reply-To: <529960.patch.be123c7166d9@nixpkgs.nixlore.dev>
References: <529960@nixpkgs.nixlore.dev> <529960.patch.be123c7166d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529960#discussion_r3383064775
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trackio/default.nix b/pkgs/development/python-modules/trackio/default.nix
> @@ -0,0 +1,108 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A lightweight, local-first, and 🆓 experiment tracking library from Hugging Face";
> +    homepage = "https://github.com/gradio-app/trackio";
> +    changelog = "https://github.com/gradio-app/trackio/blob/${finalAttrs.src.rev}/CHANGELOG.md";
> +    license = lib.licenses.mit;
> +    maintainers = [ ];

Nixpkgs already has enough unmaintained packages. Please either maintain it yourself, or find someone willing to maintain it for you or else this package will not be merged.
