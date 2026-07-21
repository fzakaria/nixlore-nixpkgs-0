From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] namecoind: 28.0 -> 31.0
Date: Tue, 21 Jul 2026 18:45:47 +0000
Message-ID: <537950.rc3624833843@nixpkgs.nixlore.dev>
In-Reply-To: <537950.patch.5cfe5f334312@nixpkgs.nixlore.dev>
References: <537950@nixpkgs.nixlore.dev> <537950.patch.5cfe5f334312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537950#discussion_r3624833843
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/namecoind/package.nix b/pkgs/by-name/na/namecoind/package.nix
> @@ -42,37 +45,36 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    checkFlags = [ "LC_ALL=en_US.UTF-8" ];
>  
>    meta = {
>      description = "Decentralized open source information registration and transfer system based on the Bitcoin cryptocurrency";
>      homepage = "https://namecoin.org";
>      license = lib.licenses.mit;
> -    maintainers = [ ];
> +    maintainers = [ lukas-sgx ];

```suggestion
    maintainers = [ lib.maintainers.lukas-sgx ];
```
