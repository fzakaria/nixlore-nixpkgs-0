From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaziFlavors.gruvbox-dark: init
Date: Mon, 29 Dec 2025 20:14:13 +0000
Message-ID: <473362.rc2651696767@nixpkgs.nixlore.dev>
In-Reply-To: <473362.patch.a0877fad588b@nixpkgs.nixlore.dev>
References: <473362@nixpkgs.nixlore.dev> <473362.patch.a0877fad588b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473362#discussion_r2651696767
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yazi/flavors/gruvbox-dark/default.nix b/pkgs/by-name/ya/yazi/flavors/gruvbox-dark/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    mkdir -p $out
> +    cp $src/* $out/
> +  '';
> +  meta = {
> +    description = "";
> +    homepage = "https://github.com/bennyyip/gruvbox-dark.yazi";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ valyntyler ];

Please [add yourself to maintainers](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md#how-to-become-a-maintainer). This should be done in a separate commit that should come before all other changes.
