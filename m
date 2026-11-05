From: "RoGreat" <RoGreat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] faugus-launcher: 2.5.4 -> 2.5.7, cleanup
Date: Thu, 05 Nov 2026 02:25:45 +0000
Message-ID: <583394.rc4475874923@nixpkgs.nixlore.dev>
In-Reply-To: <583394.patch.c1ad92446701@nixpkgs.nixlore.dev>
References: <583394@nixpkgs.nixlore.dev> <583394.patch.c1ad92446701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583394#discussion_r4475874923
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/faugus-launcher/package.nix b/pkgs/by-name/fa/faugus-launcher/package.nix
> @@ -53,61 +65,59 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
> -    maintainers = with lib.maintainers; [ RoGreat ];
> -    mainProgram = "faugus-launcher";
> +
> +    maintainers = with lib.maintainers; [
> +      RoGreat
> +      keenanweaver
> +    ];
> +

One last pick cause I don't know if that's the formatter that created these whitespaces.
