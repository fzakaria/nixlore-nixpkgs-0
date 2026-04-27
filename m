From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc/python: document fixed-point arguments (#271387)
Date: Mon, 27 Apr 2026 15:27:35 +0000
Message-ID: <477149.rc3148411794@nixpkgs.nixlore.dev>
In-Reply-To: <477149.rc3143588752@nixpkgs.nixlore.dev>
References: <477149@nixpkgs.nixlore.dev> <477149.rc3143588752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477149#discussion_r3148411794
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -207,6 +207,61 @@ following are specific to `buildPythonPackage`:
> [...]
> +  };
> +}
> +```
> +
> +You can use the `finalAttrs` pattern:
> +
> +```nix
> +buildPythonPackage (finalAttrs: {

I'm ignoring this comment per [the above discussion](https://github.com/NixOS/nixpkgs/pull/477149#discussion_r3148409199).
