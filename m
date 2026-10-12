From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fittrackee: 1.3.5 -> 1.3.6
Date: Mon, 12 Oct 2026 00:09:25 +0000
Message-ID: <573016.rc4243812374@nixpkgs.nixlore.dev>
In-Reply-To: <573016.patch.449e8b55d8a3@nixpkgs.nixlore.dev>
References: <573016@nixpkgs.nixlore.dev> <573016.patch.449e8b55d8a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573016#discussion_r4243812374
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fittrackee/package.nix b/pkgs/by-name/fi/fittrackee/package.nix
> @@ -106,11 +108,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
>      "fittrackee"
>    ];
>  
> -  disabledTests = [
> -    # Raises the error but it's not captured by the test
> -    "test_it_raises_error_when_token_body_is_invalid"
> -  ];

This update fixes this test's compatibility with the latest JWT library.
