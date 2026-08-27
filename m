From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook-sitemap: init at 0.1.2
Date: Thu, 27 Aug 2026 12:44:09 +0000
Message-ID: <556802.rc3871798774@nixpkgs.nixlore.dev>
In-Reply-To: <556802.rc3868794252@nixpkgs.nixlore.dev>
References: <556802@nixpkgs.nixlore.dev> <556802.rc3868794252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556802#discussion_r3871798774
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdbook-sitemap/package.nix b/pkgs/by-name/md/mdbook-sitemap/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  cargoHash = "sha256-7Rlrrnya8axhM4r9NxyONXkVL2lQde1BCfR3o+SIz/k=";
> +
> +  nativeCheckInputs = [ mdbook ];
> +  preCheck = ''
> +    cargo build --offline
> +  '';
> +

Good idea ! I did it !
