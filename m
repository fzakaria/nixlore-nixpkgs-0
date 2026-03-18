From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tcl.tclRequiresCheckHook: init
Date: Wed, 18 Mar 2026 15:07:42 +0000
Message-ID: <500462.rc2954130125@nixpkgs.nixlore.dev>
In-Reply-To: <500462.patch.910bdbb03360@nixpkgs.nixlore.dev>
References: <500462@nixpkgs.nixlore.dev> <500462.patch.910bdbb03360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500462#discussion_r2954130125
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/tcl.section.md b/doc/languages-frameworks/tcl.section.md
> @@ -52,3 +52,35 @@ Its use is documented in `pkgs/development/tcl-modules/by-name/README.md`.
> [...]
> +}
> +```
> +
> +roughly translates to:
> +
> +```nix
> +{
> +  postCheck = ''

```suggestion
  preDist = ''
```
According to the hook
