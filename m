From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] shinestacker: init at 1.16.2
Date: Tue, 07 Apr 2026 00:58:46 +0000
Message-ID: <498415.rc3042373788@nixpkgs.nixlore.dev>
In-Reply-To: <498415.patch.4362d838ed02@nixpkgs.nixlore.dev>
References: <498415@nixpkgs.nixlore.dev> <498415.patch.4362d838ed02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498415#discussion_r3042373788
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shinestacker/package.nix b/pkgs/by-name/sh/shinestacker/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-GDX2Aotw5PmpZylACEA0PTjTNY/Hv1W+l4v6wMTe6hE=";
> +  };
> +
> +  build-system = [
> +    python3.pkgs.setuptools
> +    python3.pkgs.setuptools-scm
> +  ];

```suggestion
  build-system = with python3.pkgs; [
    setuptools
    setuptools-scm
  ];
```
