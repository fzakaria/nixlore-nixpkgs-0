From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] typesense: 29.0 -> 30.2; python3Packages.typesense: 1.3.0 -> 2.0.0
Date: Sat, 19 Sep 2026 14:43:53 +0000
Message-ID: <503394.rc4053482271@nixpkgs.nixlore.dev>
In-Reply-To: <503394.rc3008619725@nixpkgs.nixlore.dev>
References: <503394@nixpkgs.nixlore.dev> <503394.rc3008619725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503394#discussion_r4053482271
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/typesense/default.nix b/pkgs/development/python-modules/typesense/default.nix
> @@ -7,29 +7,36 @@
> [...]
> -    ./linux-only-metrics.patch
> -    ./generated-temp-path.patch
> +    ./0001-linux-only-metrics.patch
> +    ./0002-generated-temp-path.patch
> +    ./0003-tests-fix-endpoint-path.patch
> +    ./0004-tests-fix-rule_id.patch
> +    ./0005-tests-fix-removed-fields.patch
>    ];

I think for un-merged prs, we should vendor the patches. For merged prs the commits will be fixed, so we can use fetchpatch.
