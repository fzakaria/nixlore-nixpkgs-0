From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.kaleido: 0.2.1 -> 1.1.0
Date: Fri, 20 Feb 2026 05:28:55 +0000
Message-ID: <455432.rc2831451590@nixpkgs.nixlore.dev>
In-Reply-To: <455432@nixpkgs.nixlore.dev>
References: <455432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455432#discussion_r2831451590
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/choreographer/bypass-libs-ok.patch b/pkgs/development/python-modules/choreographer/bypass-libs-ok.patch
> @@ -0,0 +1,57 @@
> [...]
> +diff --git a/choreographer/browsers/chromium.py b/choreographer/browsers/chromium.py
> +index 0ab43e5c..30862bdb 100644
> +--- a/choreographer/browsers/chromium.py
> ++++ b/choreographer/browsers/chromium.py
> +@@ -115,42 +115,7 @@ def logger_parser(
> +
> +     def _libs_ok(self) -> bool:
> +         """Return true if libs ok."""

I would recommend to just early exit those functions to avoid merge conflicts in the future.
