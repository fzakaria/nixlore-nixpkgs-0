From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.python-etherscan-api: init at 2.1.0
Date: Tue, 12 Aug 2025 22:33:22 +0000
Message-ID: <432996.rc2271450327@nixpkgs.nixlore.dev>
In-Reply-To: <432996.patch.6cb7f918fcd1@nixpkgs.nixlore.dev>
References: <432996@nixpkgs.nixlore.dev> <432996.patch.6cb7f918fcd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432996#discussion_r2271450327
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-etherscan-api/default.nix b/pkgs/development/python-modules/python-etherscan-api/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  # Tests require an API key
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "etherscan" ];
> +
> +  meta = {
> +    description = "A minimal, yet complete, python API for etherscan.io";
> +    homepage = "https://github.com/pcko1/etherscan-python";

```suggestion
    homepage = "https://github.com/pcko1/etherscan-python";
    changelog = "https://github.com/pcko1/etherscan-python/releases/tag/${src.tag}";
```
