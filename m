From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] piliplus: init at 1.1.4.1
Date: Wed, 27 Aug 2025 12:22:45 +0000
Message-ID: <436676.rc2303766295@nixpkgs.nixlore.dev>
In-Reply-To: <436676.patch.7a7ffbfd6604@nixpkgs.nixlore.dev>
References: <436676@nixpkgs.nixlore.dev> <436676.patch.7a7ffbfd6604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436676#discussion_r2303766295
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/piliplus/package.nix b/pkgs/by-name/pi/piliplus/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +
> +let
> +  version = "1.1.4.1";
> +  rev = "288d554de9bd79ed52582d95517a3d2ea59e6e06";
> +
> +  description = "Third-party Bilibili client developed in Flutter";
> +in
> +flutter335.buildFlutterApplication.override

Looks like `buildFlutterApplication` needs to make use of `lib.extendMkDerivation`!
