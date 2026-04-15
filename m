From: "squat" <squat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.fastmcp: 3.2.3 -> 3.2.4
Date: Wed, 15 Apr 2026 16:15:18 +0000
Message-ID: <510339.rc3087851684@nixpkgs.nixlore.dev>
In-Reply-To: <510339.patch.7228a0c5f8a9@nixpkgs.nixlore.dev>
References: <510339@nixpkgs.nixlore.dev> <510339.patch.7228a0c5f8a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510339#discussion_r3087851684
X-GitHub-Login: squat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastmcp/default.nix b/pkgs/development/python-modules/fastmcp/default.nix
> @@ -173,7 +198,30 @@ buildPythonPackage (finalAttrs: {
> [...]
> +    # which is not yet available in nixpkgs.
> +    "tests/apps/test_approval.py"
> +    "tests/apps/test_choice.py"
> +    "tests/apps/test_file_upload.py"
> +    "tests/apps/test_form.py"
> +    "tests/test_apps.py"
> +    "tests/test_apps_prefab.py"
> +    "tests/test_fastmcp_app.py"

These exclusions can go away once we merge: https://github.com/NixOS/nixpkgs/pull/510123
