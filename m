From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gamdl: init at 3.8.4
Date: Mon, 11 Aug 2025 21:25:05 +0000
Message-ID: <432872.rc2268057760@nixpkgs.nixlore.dev>
In-Reply-To: <432872.patch.9c63d3e05291@nixpkgs.nixlore.dev>
References: <432872@nixpkgs.nixlore.dev> <432872.patch.9c63d3e05291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432872#discussion_r2268057760
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gamdl/package.nix b/pkgs/by-name/ga/gamdl/package.nix
> @@ -0,0 +1,137 @@
> [...]
> +      pname = "pymp4";
> +      version = "1.4.0";
> +      sha256 = "bc9e77732a8a143d34c38aa862a54180716246938e4bf3e07585d19252b77bb5";
> +    };
> +    nativeBuildInputs = with python3Packages; [ poetry-core ];
> +    deps = [ construct ];
> +    meta = with lib; {
> +      description = "A python library for parsing and manipulating MP4 files";

```suggestion
      description = "Python library for parsing and manipulating MP4 files";
```
