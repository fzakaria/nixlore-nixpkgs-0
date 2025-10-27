From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dtc: Clean-up and fix cross-builds
Date: Mon, 27 Oct 2025 20:21:37 +0000
Message-ID: <450055.rc2466974774@nixpkgs.nixlore.dev>
In-Reply-To: <450055.patch.748797ed6229@nixpkgs.nixlore.dev>
References: <450055@nixpkgs.nixlore.dev> <450055.patch.748797ed6229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450055#discussion_r2466974774
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dt/dtc/package.nix b/pkgs/by-name/dt/dtc/package.nix
> @@ -8,14 +9,17 @@
> [...]
> -  replaceVars,
>    swig,
>    libyaml,
> +  bash,
> +  testers,
> +  pythonSupport ? false,
> +  python3,
> +  setuptools-scm ? null,

```suggestion
  setuptools-scm,
```
that cannot be null
