From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.django-mdeditor: drop
Date: Sat, 02 May 2026 19:44:41 +0000
Message-ID: <515503.rc3177132440@nixpkgs.nixlore.dev>
In-Reply-To: <515503.patch.8ab8c75c394c@nixpkgs.nixlore.dev>
References: <515503@nixpkgs.nixlore.dev> <515503.patch.8ab8c75c394c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515503#discussion_r3177132440
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
> @@ -191,6 +191,8 @@
>  
>  - `python3Packages.pikepdf` no longer builds with mupdf support by default, which may be nice in Jupyter and iPython. Build with `withMupdf = true` if this is required.
>  
> +- `python3Packages.django-mdeditor` has been removed, as it was unmaintained and the subject of a [significant security vulnerability](https://github.com/NixOS/nixpkgs/issues/515462).

```suggestion
- `python3Packages.django-mdeditor` has been removed, as it was unmaintained upstream and the latest release was vulnerable to a [critical security vulnerability](https://github.com/NixOS/nixpkgs/issues/515462).
```
