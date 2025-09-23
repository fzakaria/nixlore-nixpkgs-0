From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: add coqWithPackages/coqWithPackages' functions
Date: Tue, 23 Sep 2025 08:33:21 +0000
Message-ID: <444257.rc2371575229@nixpkgs.nixlore.dev>
In-Reply-To: <444257.rc2367223827@nixpkgs.nixlore.dev>
References: <444257@nixpkgs.nixlore.dev> <444257.rc2367223827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444257#discussion_r2371575229
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/coq.section.md b/doc/languages-frameworks/coq.section.md
> @@ -10,6 +10,35 @@ The Coq derivation is overridable through the `coq.override overrides`, where ov
> [...]
> +```
> +
> +For more flexibility, you can use `coq.withPackages'` with a list (which can make use of arbitrary package sets).
> +
> +
> +```nix
> +coq_8_20.withPackages' [
> +  coqPackages_8_19.mathcomp

Just use the same version for everything
```suggestion
coq_8_20.withPackages' [
  coqPackages_8_20.mathcomp
```
