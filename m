From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add openziti's ziti and ziti-edge-tunnel programs
Date: Fri, 16 Jan 2026 23:43:18 +0000
Message-ID: <453502.rc2700337357@nixpkgs.nixlore.dev>
In-Reply-To: <453502.patch.adb9966a6ef9@nixpkgs.nixlore.dev>
References: <453502@nixpkgs.nixlore.dev> <453502.patch.adb9966a6ef9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453502#discussion_r2700337357
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/ziti-edge-tunnel/package.nix b/pkgs/by-name/zi/ziti-edge-tunnel/package.nix
> @@ -0,0 +1,133 @@
> [...]
> +    rev = "87350797774530b6ba9c00017f0f53dd57e6c38e";
> +    hash = "sha256-Gz0/b9jcC1I0fmguSMkV0xiqKWq7vzUVT0Bd1F4iqkA=";
> +  };
> +  tlsuv_src = pkgs.fetchFromGitHub {
> +    owner = "openziti";
> +    repo = "tlsuv";
> +    rev = "v0.39.5";
> +    hash = "sha256-3yY7DDTM6/WsCLxB2rZErRPvkjda4azuLwVUu/1+fuQ=";

```suggestion
    hash = "sha256-HO/cmcpS/sWI92MeyqadP1HgaTdnbjB1K0w7GGsM0YQ=";
```

Looks like the hash is invalid:

```shell
error: hash mismatch in fixed-output derivation '/nix/store/896sri9cznc3x5ivrcmd5wxkgildl2lc-source.drv':
         specified: sha256-3yY7DDTM6/WsCLxB2rZErRPvkjda4azuLwVUu/1+fuQ=
            got:    sha256-HO/cmcpS/sWI92MeyqadP1HgaTdnbjB1K0w7GGsM0YQ=
```
