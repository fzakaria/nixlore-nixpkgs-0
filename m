From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] skypilot: 0.8.1 -> 0.12.0
Date: Sun, 19 Apr 2026 23:08:26 +0000
Message-ID: <511582.rc3107654543@nixpkgs.nixlore.dev>
In-Reply-To: <511582.patch.be48fe65306b@nixpkgs.nixlore.dev>
References: <511582@nixpkgs.nixlore.dev> <511582.patch.be48fe65306b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511582#discussion_r3107654543
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/skypilot/package.nix b/pkgs/by-name/sk/skypilot/package.nix
> @@ -53,8 +245,12 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
>      homepage = "https://github.com/skypilot-org/skypilot";
> +    changelog = "https://github.com/skypilot-org/skypilot/releases/tag/${finalAttrs.src.tag}";
>      license = lib.licenses.asl20;
> -    maintainers = with lib.maintainers; [ seanrmurphy ];
> +    maintainers = with lib.maintainers; [
> +      seanrmurphy
> +      daspk04
> +    ];

This needs to be in its own commit:
`skypilot: add daspk04 to maintainers`
