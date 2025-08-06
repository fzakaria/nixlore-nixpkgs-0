From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kanidm_1_7: init at 1.7.1
Date: Wed, 06 Aug 2025 18:36:18 +0000
Message-ID: <430205.rc2257973319@nixpkgs.nixlore.dev>
In-Reply-To: <430205.patch.9b6cad46ea7f@nixpkgs.nixlore.dev>
References: <430205@nixpkgs.nixlore.dev> <430205.patch.9b6cad46ea7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430205#discussion_r2257973319
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kanidm/generic.nix b/pkgs/by-name/ka/kanidm/generic.nix
> @@ -49,16 +64,13 @@ rustPlatform.buildRustPackage rec {
>      inherit hash;
>    };

Do you think it would make sense to use `finalAttrs.version` in the rev? It kind of feels like it would be more correct (to me) but it doesn't actually make overriding any easier since overriding the hash requires overriding the src anyway.

Otherwise LGTM!
