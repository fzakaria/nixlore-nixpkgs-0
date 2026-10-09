From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/tests: implement X11 for nspawn; nixos/tests/firefox*: migrate to nspawn
Date: Fri, 09 Oct 2026 20:18:44 +0000
Message-ID: <543078.rc4234209275@nixpkgs.nixlore.dev>
In-Reply-To: <543078.patch.8a8d00e90ea6@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev> <543078.patch.8a8d00e90ea6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078#discussion_r4234209275
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
> @@ -101,6 +101,48 @@
> [...]
> +    "meta_l": "super",
> +    "meta_r": "super",
> +    "shift": "shift",
> +}
> +
> +
> +def x11_key_name(key: str) -> str:
> +    """Translate a key from the test driver vocabulary to an X11 key chord."""

This docstring would really benefit from an example.
