From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc/python: document fixed-point arguments (#271387)
Date: Sun, 11 Jan 2026 01:01:14 +0000
Message-ID: <477149.rc2679129287@nixpkgs.nixlore.dev>
In-Reply-To: <477149.rc2661746766@nixpkgs.nixlore.dev>
References: <477149@nixpkgs.nixlore.dev> <477149.rc2661746766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477149#discussion_r2679129287
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -207,6 +207,40 @@ following are specific to `buildPythonPackage`:
> [...]
> +
> +```nix
> +buildPythonPackage (finalAttrs: {
> +  pname = "pyspread";
> +  version = "2.4";
> +  src = fetchPypi {
> +    pname = "pyspread";
> +    inherit (finalAttrs) version;

Yeah, it might be stable, if the library name already is normalized, but uppercase, dashes, etc. will cause flapping every once in a while.
