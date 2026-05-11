From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.garmin_connect: 0.2.38 -> 3.0.5
Date: Mon, 11 May 2026 10:38:49 +0000
Message-ID: <518836.rc3218178498@nixpkgs.nixlore.dev>
In-Reply-To: <518836.patch.6feb747491b1@nixpkgs.nixlore.dev>
References: <518836@nixpkgs.nixlore.dev> <518836.patch.6feb747491b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518836#discussion_r3218178498
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ha-garmin/default.nix b/pkgs/development/python-modules/ha-garmin/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  dependencies = [
> +    curl-cffi
> +    pydantic
> +    requests
> +  ];
> +
> +  # No tests packaged
> +  doCheck = false;

https://github.com/cyberjunky/ha-garmin/tree/v0.1.19/tests?
