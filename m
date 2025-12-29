From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] json-tui: init at 1.4.1
Date: Mon, 29 Dec 2025 17:17:03 +0000
Message-ID: <475088.rc2651413101@nixpkgs.nixlore.dev>
In-Reply-To: <475088.patch.5ab97caa36ec@nixpkgs.nixlore.dev>
References: <475088@nixpkgs.nixlore.dev> <475088.patch.5ab97caa36ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475088#discussion_r2651413101
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/js/json-tui/package.nix b/pkgs/by-name/js/json-tui/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  nativeBuildInputs = [ cmake ];
> +
> +  checkInputs = [ gbenchmark ];
> +
> +  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
> +
> +  cmakeFlags = [
> +    "-Wno-dev"

Please, add a comment explaining why we need this flag.
