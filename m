From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix-scheduler-hook: init at 0.4.0
Date: Mon, 09 Feb 2026 02:17:16 +0000
Message-ID: <471136.rc2780302975@nixpkgs.nixlore.dev>
In-Reply-To: <471136.patch.477b964c2544@nixpkgs.nixlore.dev>
References: <471136@nixpkgs.nixlore.dev> <471136.patch.477b964c2544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471136#discussion_r2780302975
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openpbs/package.nix b/pkgs/by-name/op/openpbs/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +    libedit
> +    hwloc
> +    libical
> +    krb5
> +    munge
> +  ];
> +
> +  patchPhase = ''

```suggestion
  postPatch = ''
```
