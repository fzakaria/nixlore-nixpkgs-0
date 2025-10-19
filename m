From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.peeringdb: init at 2.3.0
Date: Sun, 19 Oct 2025 13:03:15 +0000
Message-ID: <444659.rc2443303492@nixpkgs.nixlore.dev>
In-Reply-To: <444659.patch.cb33153cbad5@nixpkgs.nixlore.dev>
References: <444659@nixpkgs.nixlore.dev> <444659.patch.cb33153cbad5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444659#discussion_r2443303492
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/confu/default.nix b/pkgs/development/python-modules/confu/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  ];
> +
> +  meta = {
> +    description = "Configuration file validation and generation";
> +    homepage = "https://pypi.org/project/confu/";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ xgwq ];
> +    mainProgram = "confu";

The package has no executable.

```suggestion
```
