From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.modelscope: 1.37.1 -> 1.38.1
Date: Tue, 28 Jul 2026 08:57:22 +0000
Message-ID: <546556.rc3664163819@nixpkgs.nixlore.dev>
In-Reply-To: <546556.patch.fc678451e463@nixpkgs.nixlore.dev>
References: <546556@nixpkgs.nixlore.dev> <546556.patch.fc678451e463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546556#discussion_r3664163819
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/modelscope-hub/default.nix b/pkgs/development/python-modules/modelscope-hub/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    "tests/test_compat_snapshot_download.py"
> +    "tests/test_legacy_cache_detection.py"
> +    "tests/cli/test_mcp.py"
> +  ];
> +
> +  disabledTests = [
> +    "test_datetime_passthrough"
> +  ];

Please open upstream issues with these test failures, and put a link & small description here of the failures in a Nix comment.
