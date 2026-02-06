From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_shrinkray:_25.9.1-unstable-2025-09-11_=E2=86=92?= =?utf-8?q?_26.1.1.0?=
Date: Fri, 06 Feb 2026 23:28:56 +0000
Message-ID: <483827.rc2776427229@nixpkgs.nixlore.dev>
In-Reply-To: <483827.rc2772328138@nixpkgs.nixlore.dev>
References: <483827@nixpkgs.nixlore.dev> <483827.rc2772328138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483827#discussion_r2776427229
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shrinkray/package.nix b/pkgs/by-name/sh/shrinkray/package.nix
> @@ -1,49 +1,73 @@
> [...]
> +    textual
> +    textual-plotext
>      humanize
>      libcst
>      exceptiongroup
>      binaryornot
>    ];
> +  propagatedNativeBuildInputs = [

Adjusted to patch in absolute paths. This required disabling the tests that pretend the utilities are missing.
