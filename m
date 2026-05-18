From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [python-updates] python3: 3.13 -> 3.14
Date: Mon, 18 May 2026 16:17:20 +0000
Message-ID: <521373.rc3260412652@nixpkgs.nixlore.dev>
In-Reply-To: <521373.patch.d00eb26967df@nixpkgs.nixlore.dev>
References: <521373@nixpkgs.nixlore.dev> <521373.patch.d00eb26967df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521373#discussion_r3260412652
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vcs-versioning/default.nix b/pkgs/development/python-modules/vcs-versioning/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    repo = "setuptools-scm";
> +    tag = "vcs-versioning-v${finalAttrs.version}";
> +    hash = "sha256-CfRzupWFtvmQLbubyr+eXRnLi4auZc2PA/Zz0aFNgaU=";
> +  };
> +
> +  env.SETUPTOOLS_SCM_PRETEND_VERSION = finalAttrs.version;
> +
> +  # sourceRoot = "${finalAttrs.src.name}/vcs-versioning";

Whats up with this line?
