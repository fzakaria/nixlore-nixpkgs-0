From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cheating-daddy: init at 0.4
Date: Sun, 28 Sep 2025 10:33:07 +0000
Message-ID: <440341.rc2385377545@nixpkgs.nixlore.dev>
In-Reply-To: <440341.patch.d6a6e12ed414@nixpkgs.nixlore.dev>
References: <440341@nixpkgs.nixlore.dev> <440341.patch.d6a6e12ed414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440341#discussion_r2385377545
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/cheating-daddy/package.nix b/pkgs/by-name/ch/cheating-daddy/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "sohzm";
> +    repo = "cheating-daddy";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-yoUHBxiuwFdHF5uvQEFrjONnqBdks5gJgTvX1ME5Vv8=";
> +  };
> +

Please add nix-update-script
