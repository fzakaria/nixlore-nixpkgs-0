From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openconnect-sso: init at 0.8.1-unstable-2023-08-22
Date: Thu, 23 Oct 2025 20:11:59 +0000
Message-ID: <453374.rc2457124301@nixpkgs.nixlore.dev>
In-Reply-To: <453374.patch.de4a0fb9c821@nixpkgs.nixlore.dev>
References: <453374@nixpkgs.nixlore.dev> <453374.patch.de4a0fb9c821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453374#discussion_r2457124301
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openconnect-sso/package.nix b/pkgs/by-name/op/openconnect-sso/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    toml
> +  ];
> +
> +  pythonRelaxDeps = [
> +    "keyring"
> +  ];
> +
> +  propagatedBuildInputs = [ openconnect ];

```suggestion
```
Hardcode the path to the binary using `substituteAll` or a patch instead.
