From: "sotormd" <sotormd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bleur: init at 0.0.7
Date: Tue, 12 May 2026 12:27:12 +0000
Message-ID: <518042.rc3226351757@nixpkgs.nixlore.dev>
In-Reply-To: <518042.patch.5dfaead13cf5@nixpkgs.nixlore.dev>
References: <518042@nixpkgs.nixlore.dev> <518042.patch.5dfaead13cf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518042#discussion_r3226351757
X-GitHub-Login: sotormd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bleur/package.nix b/pkgs/by-name/bl/bleur/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  cargoHash = "sha256-edeegm0QeXqj0E46+BHcmJMU1Ewn6p9hi3WArDtyVnI=";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ openssl ];
> +  strictDeps = true;
> +
> +  meta = {
> +    description = "That buddy that will get everything ready for you";

consider replacing this with a more informative description, eg. from upstream `Template manager & buddy for bleur templates`
