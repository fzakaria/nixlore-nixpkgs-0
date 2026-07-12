From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.bandcamp-async-api: init at 0.2.2
Date: Sun, 12 Jul 2026 19:03:46 +0000
Message-ID: <540088.rc3566927013@nixpkgs.nixlore.dev>
In-Reply-To: <540088.rc3565211827@nixpkgs.nixlore.dev>
References: <540088@nixpkgs.nixlore.dev> <540088.rc3565211827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540088#discussion_r3566927013
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bandcamp-async-api/default.nix b/pkgs/development/python-modules/bandcamp-async-api/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    pytestCheckHook
> +  ];
> +
> +  meta = {
> +    description = "Modern, asynchronous Python client for the Bandcamp API";
> +    homepage = "https://github.com/ALERTua/bandcamp_async_api";
> +    # https://github.com/ALERTua/bandcamp_async_api/issues/34
> +    license = lib.licenses.unfree;

I actually forget to change that, but you are right, we cannot enable it because of the license.
