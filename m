From: "r1w1s1" <r1w1s1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hypriv: init at 0.1.0
Date: Tue, 08 Dec 2026 11:45:29 +0000
Message-ID: <599049.rc4840222545@nixpkgs.nixlore.dev>
In-Reply-To: <599049.rc4839214987@nixpkgs.nixlore.dev>
References: <599049@nixpkgs.nixlore.dev> <599049.rc4839214987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599049#discussion_r4840222545
X-GitHub-Login: r1w1s1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208114529.-UfO1GTFzQSUfqheuEcUT4uzPAxpfp3YMJ_JnQIOklI@z>

> diff --git a/pkgs/by-name/hy/hypriv/package.nix b/pkgs/by-name/hy/hypriv/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "An image viewer written in hyprtoolkit";
> +    homepage = "https://github.com/hyprwm/hypriv";
> +    changelog = "https://github.com/hyprwm/hypriv/releases/tag/${finalAttrs.src.tag}";
> +    license = lib.licenses.bsd3;
> +    maintainers = with lib.maintainers; [ r1w1s1 ];

Added, thanks!
