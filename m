From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.kaleido: 0.2.1 -> 1.1.0
Date: Fri, 20 Feb 2026 05:29:35 +0000
Message-ID: <455432.rc2831453145@nixpkgs.nixlore.dev>
In-Reply-To: <455432@nixpkgs.nixlore.dev>
References: <455432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455432#discussion_r2831453145
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/choreographer/nixpkgs-chromium.patch b/pkgs/development/python-modules/choreographer/nixpkgs-chromium.patch
> @@ -0,0 +1,125 @@
> [...]
> ++    return Path("@chromium_bin@")
> +
> +
> + # https://stackoverflow.com/questions/39296101/python-zipfile-removes-execute-permissions-from-binaries
> +@@ -92,76 +67,7 @@ def get_chrome_sync(  # noqa: PLR0912, C901
> +     *,
> +     verbose: bool = False,
> + ) -> Path | str:

I would recommend to return early here.
