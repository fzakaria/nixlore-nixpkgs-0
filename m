From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.google-play-scraper: init at 1.2.7, python3Packages.shelljob: init at 0.6.3, python3Packages.apksigtool: init at 0.1.0, python3Packages.httptools: init at 5.0.0, python3Packages.libsast: init at 3.1.8, mobsf: init at 4.5.2
Date: Mon, 07 Sep 2026 17:49:23 +0000
Message-ID: <435936.rc3951805199@nixpkgs.nixlore.dev>
In-Reply-To: <435936.patch.7a3d69cd5df9@nixpkgs.nixlore.dev>
References: <435936@nixpkgs.nixlore.dev> <435936.patch.7a3d69cd5df9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435936#discussion_r3951805199
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/google-play-scraper/default.nix b/pkgs/development/python-modules/google-play-scraper/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    "test_continuation_token_preserves_argument_info"
> +    "test_reply_data"
> +    "test_score_filter"
> +    "test_sort_by_most_relevant"
> +    "test_sort_by_newest"
> +    "test_request_multiple_times"
> +    "test_request_once"
> +  ];

Why not disable this path with disabledTestPaths?

https://github.com/JoMingyu/google-play-scraper/tree/master/tests/e2e_tests
