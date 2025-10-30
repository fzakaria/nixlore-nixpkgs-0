From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] all-packages: do not export lib functions from pkgs
Date: Thu, 30 Oct 2025 16:16:13 +0000
Message-ID: <455775.rc2478719162@nixpkgs.nixlore.dev>
In-Reply-To: <455775.patch.03bb7d81954d@nixpkgs.nixlore.dev>
References: <455775@nixpkgs.nixlore.dev> <455775.patch.03bb7d81954d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455775#discussion_r2478719162
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
> @@ -15,11 +15,9 @@
> [...]
>  
>  {
> +  lib,
>    pkgs',
>    emacs',
> -  makeScope,
> -  makeOverridable,
> -  dontRecurseIntoAttrs,

Checked the emacs overlay for each of these, no hits.
