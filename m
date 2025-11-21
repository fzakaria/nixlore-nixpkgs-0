From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud: build from source
Date: Fri, 21 Nov 2025 13:33:51 +0000
Message-ID: <442910.rc2549781124@nixpkgs.nixlore.dev>
In-Reply-To: <442910.r3492744322@nixpkgs.nixlore.dev>
References: <442910@nixpkgs.nixlore.dev> <442910.r3492744322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442910#discussion_r2549781124
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-jinja2-compat/default.nix b/pkgs/development/python-modules/sphinx-jinja2-compat/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +        owner = "youknowone";
> +        repo = "python-deadlib";
> +        tag = "v${version}";
> +        hash = "sha256-Q6U4yutjcbcMxrCfoYC5mAMMCvz3YxsF7UrBuFBoSvk=";
> +      };
> +
> +      # The patch contains binary files, so it has to be applied manually: https://github.com/NixOS/nixpkgs/issues/204320
> +      patchPhase = ''

```suggestion
      postPatch = ''
```
