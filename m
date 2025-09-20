From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kb-python: init at 0.30.1
Date: Sat, 20 Sep 2025 14:13:13 +0000
Message-ID: <438016.rc2365643606@nixpkgs.nixlore.dev>
In-Reply-To: <438016.patch.05f4f5c0a91c@nixpkgs.nixlore.dev>
References: <438016@nixpkgs.nixlore.dev> <438016.patch.05f4f5c0a91c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438016#discussion_r2365643606
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ngs-tools/default.nix b/pkgs/development/python-modules/ngs-tools/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Reusable tools for working with next-generation sequencing (NGS) data";
> +    downloadPage = "https://github.com/Lioscro/ngs-tools";
> +    homepage = "";

```suggestion
    homepage = "https://ngs-tools.readthedocs.io/";
```
