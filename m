From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.asynch: init at 0.3.1
Date: Fri, 28 Aug 2026 00:49:19 +0000
Message-ID: <536995.rc3876999253@nixpkgs.nixlore.dev>
In-Reply-To: <536995.patch.512c024af10f@nixpkgs.nixlore.dev>
References: <536995@nixpkgs.nixlore.dev> <536995.patch.512c024af10f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536995#discussion_r3876999253
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/asynch/default.nix b/pkgs/development/python-modules/asynch/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    "asynch"
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "An asyncio driver for ClickHouse with native TCP support";
> +    homepage = "https://pypi.org/project/asynch";

```suggestion
    homepage = "https://github.com/long2ice/asynch";
```
