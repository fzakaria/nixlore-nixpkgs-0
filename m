From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: Encourage use of python3Packages rather than python3.pkgs
Date: Mon, 13 Oct 2025 21:56:23 +0000
Message-ID: <439689.rc2427395120@nixpkgs.nixlore.dev>
In-Reply-To: <439689.patch.f37a177e1f73@nixpkgs.nixlore.dev>
References: <439689@nixpkgs.nixlore.dev> <439689.patch.f37a177e1f73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439689#discussion_r2427395120
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -1913,18 +1899,19 @@ If you need to change a package's attribute(s) from `configuration.nix` you coul
>  ```nix
>  {
>    nixpkgs.config.packageOverrides = super: {
> -    python3 = super.python3.override {

Not sure if changing this is sensible. If someone doesn't override `python3Packages` what's the point?
Maybe these overlays should all override `python3Packages` instead of `python3`.
