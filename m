From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neuropil: init at 1.0.2
Date: Wed, 30 Sep 2026 18:17:38 +0000
Message-ID: <544086.rc4147880673@nixpkgs.nixlore.dev>
In-Reply-To: <544086.patch.32df84fb775e@nixpkgs.nixlore.dev>
References: <544086@nixpkgs.nixlore.dev> <544086.patch.32df84fb775e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544086#discussion_r4147880673
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neuropil/package.nix b/pkgs/by-name/ne/neuropil/package.nix
> @@ -0,0 +1,137 @@
> [...]
> +      In effect its users will benefit from the new way of secure, scalable and
> +      souvereign data integration to easily comply with legal, organizational,
> +      operational and compliance regulations and requirements.
> +    '';
> +    homepage = "https://gitlab.com/pi-lar/neuropil";
> +    mainProgram = "neuropil";
> +    platforms = lib.platforms.all;
> +    license = with lib.licenses; [

suggestion, license combinators

EDIT: may not be trivial from looking at the last paragraph in the readme. nevermind.
