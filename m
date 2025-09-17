From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asapo-client: init at 25.03.0
Date: Wed, 17 Sep 2025 19:40:26 +0000
Message-ID: <443444.rc2356577334@nixpkgs.nixlore.dev>
In-Reply-To: <443444.patch.b7d498fa3202@nixpkgs.nixlore.dev>
References: <443444@nixpkgs.nixlore.dev> <443444.patch.b7d498fa3202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443444#discussion_r2356577334
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asapo-client/package.nix b/pkgs/by-name/as/asapo-client/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  cmakeFlags = [
> +    "-DBUILD_PYTHON=OFF"
> +    "-DBUILD_CLIENTS_ONLY=ON"
> +  ];
> +
> +  patches = [ ./remove-git.patch ];
> +
> +  # The bundled rapidjson doesn't compile with gcc-14 and higher.

Do we debundle also the rest?
