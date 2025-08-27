From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.solaredge-local: init at 0.2.3
Date: Wed, 27 Aug 2025 04:26:16 +0000
Message-ID: <437379.rc2302801924@nixpkgs.nixlore.dev>
In-Reply-To: <437379.patch.0bf8e76a206f@nixpkgs.nixlore.dev>
References: <437379@nixpkgs.nixlore.dev> <437379.patch.0bf8e76a206f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437379#discussion_r2302801924
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uplink/default.nix b/pkgs/development/python-modules/uplink/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    pytest-twisted
> +  ]
> +  ++ lib.flatten (lib.attrValues optional-dependencies);
> +
> +  pythonImportsCheck = [ "uplink" ];
> +
> +  meta = {
> +    description = "A declarative HTTP client for Python";

```suggestion
    description = "Declarative HTTP client for Python";
```
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
