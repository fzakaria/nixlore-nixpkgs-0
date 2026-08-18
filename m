From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] badkeys: fix tests
Date: Tue, 18 Aug 2026 06:10:48 +0000
Message-ID: <553608.rc3801475498@nixpkgs.nixlore.dev>
In-Reply-To: <553608.patch.24827d9bdeda@nixpkgs.nixlore.dev>
References: <553608@nixpkgs.nixlore.dev> <553608.patch.24827d9bdeda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553608#discussion_r3801475498
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/badkeys/package.nix b/pkgs/by-name/ba/badkeys/package.nix
> @@ -18,6 +19,20 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
> +    (fetchpatch {
> +      name = "Adapt-tests-for-rsainvalid-check-for-latest-Python-c.patch";
> +      url = "https://github.com/badkeys/badkeys/commit/0bdcc68378bf389aebcc714b8c24de1c8a88a4e9.patch";
> +      hash = "sha256-geLEpoKhUhAFF38OuKQGG6rX4Y5IzpHieLWTmUQI5Bk=";
> +    })
> +    (fetchpatch {
> +      name = "Add-test-for-Diffie-Hellman-DH-key.patch";
> +      url = "https://github.com/badkeys/badkeys/commit/4e16c47dc79dd98865f4e3ec4b981306630a57a3.patch";

`https://github.com/badkeys/badkeys/commit/4e16c47dc79dd98865f4e3ec4b981306630a57a3.patch?full_index=1`
