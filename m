From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] entangled: init at 2.4.3
Date: Sun, 16 Aug 2026 12:23:58 +0000
Message-ID: <540045.rc3791734666@nixpkgs.nixlore.dev>
In-Reply-To: <540045.patch.7d1387f614e8@nixpkgs.nixlore.dev>
References: <540045@nixpkgs.nixlore.dev> <540045.patch.7d1387f614e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540045#discussion_r3791734666
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/brei/default.nix b/pkgs/development/python-modules/brei/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    "brei"
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A minimal build system";
> +    homepage = "https://pypi.org/project/brei";

```suggestion
    homepage = "https://github.com/entangled/brei";
```
