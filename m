From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc/python: document fixed-point arguments (#271387)
Date: Thu, 08 Jan 2026 10:46:11 +0000
Message-ID: <477149.rc2671852185@nixpkgs.nixlore.dev>
In-Reply-To: <477149.rc2665621884@nixpkgs.nixlore.dev>
References: <477149@nixpkgs.nixlore.dev> <477149.rc2665621884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477149#discussion_r2671852185
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -207,6 +207,45 @@ following are specific to `buildPythonPackage`:
> [...]
> +```
> +
> +See the [general documentation on fixed-point arguments](#chap-build-helpers-finalAttrs) for more details on the benefits of this pattern.
> +
> +NOTE: The following attributes, are not available in `finalAttrs`, but are available in `finalAttrs.passthru`:
> +
> +- `format`
> +- `optional-dependencies`

You mean this?

https://github.com/user-attachments/assets/95565519-ffb3-4091-9cba-71e4a06d3b3c

It is from another thread technically.
