From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.hyponcloud: init at 0.9.0
Date: Mon, 23 Mar 2026 00:51:47 +0000
Message-ID: <502299.rc2972380829@nixpkgs.nixlore.dev>
In-Reply-To: <502299.patch.46e433c436e5@nixpkgs.nixlore.dev>
References: <502299@nixpkgs.nixlore.dev> <502299.patch.46e433c436e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502299#discussion_r2972380829
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hyponcloud/default.nix b/pkgs/development/python-modules/hyponcloud/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "jcisio";
> +    repo = "hyponcloud";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-ZFolkhyXauUS+6rbCjSp+5Oxfp3Y7oh8fjXHwDi+zKA=";
> +  };
> +
> +  env.SETUPTOOLS_SCM_PRETEND_VERSION = finalAttrs.version;

```suggestion
```

the setuptools-scm setup hook already takes care of this
