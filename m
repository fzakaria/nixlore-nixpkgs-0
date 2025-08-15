From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bili-live-tool: init at 0.3.9
Date: Fri, 15 Aug 2025 21:00:32 +0000
Message-ID: <433889.rc2279880649@nixpkgs.nixlore.dev>
In-Reply-To: <433889.patch.33fba9b6ba43@nixpkgs.nixlore.dev>
References: <433889@nixpkgs.nixlore.dev> <433889.patch.33fba9b6ba43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433889#discussion_r2279880649
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bili-live-tool/package.nix b/pkgs/by-name/bi/bili-live-tool/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    [tool.setuptools]
> +    packages = ["src"]
> +    TOML
> +  '';
> +
> +  pyproject = true;
> +
> +  nativeBuildInputs = with python3Packages; [ setuptools ];

```suggestion
  build-system = with python3Packages; [ setuptools ];
```
