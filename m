From: "Merikei" <Merikei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc/python: document fixed-point arguments (#271387)
Date: Sun, 11 Jan 2026 00:59:43 +0000
Message-ID: <477149.rc2679128721@nixpkgs.nixlore.dev>
In-Reply-To: <477149.rc2661746766@nixpkgs.nixlore.dev>
References: <477149@nixpkgs.nixlore.dev> <477149.rc2661746766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477149#discussion_r2679128721
X-GitHub-Login: Merikei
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

> it is often untied

So this means while this documentation suggest untying it, tying `pname` is also accepted?
