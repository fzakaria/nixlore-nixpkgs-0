From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jwtcat: init at 0-unstable-2022-10-15
Date: Mon, 16 Mar 2026 23:13:36 +0000
Message-ID: <498143.rc2943503309@nixpkgs.nixlore.dev>
In-Reply-To: <498143.patch.58a2e2f971cf@nixpkgs.nixlore.dev>
References: <498143@nixpkgs.nixlore.dev> <498143.patch.58a2e2f971cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498143#discussion_r2943503309
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jw/jwtcat/package.nix b/pkgs/by-name/jw/jwtcat/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    hash = "sha256-pk0/Lzw4yUIXfLBX/0Xwaecio42MjLYUzECQ8xaH3vY=";
> +  };
> +
> +  propagatedBuildInputs = with python3Packages; [
> +    pyjwt
> +    coloredlogs
> +    tqdm
> +  ];

```suggestion
  dependencies = with python3Packages; [
    pyjwt
    coloredlogs
    tqdm
  ];
```
