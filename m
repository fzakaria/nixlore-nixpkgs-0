From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.django-mdeditor: drop
Date: Sun, 03 May 2026 12:04:55 +0000
Message-ID: <515503.rc3178082149@nixpkgs.nixlore.dev>
In-Reply-To: <515503.rc3177132440@nixpkgs.nixlore.dev>
References: <515503@nixpkgs.nixlore.dev> <515503.rc3177132440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515503#discussion_r3178082149
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
> @@ -191,6 +191,8 @@
>  
>  - `python3Packages.pikepdf` no longer builds with mupdf support by default, which may be nice in Jupyter and iPython. Build with `withMupdf = true` if this is required.
>  
> +- `python3Packages.django-mdeditor` has been removed, as it was unmaintained and the subject of a [significant security vulnerability](https://github.com/NixOS/nixpkgs/issues/515462).

Thanks, but this suggestion is for a different file: the release notes. Please apply this suggestion as well and squash your commits (CI is currently failing because of the commit message).
