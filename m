From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pysail: init at 0.6.4
Date: Wed, 17 Jun 2026 20:15:52 +0000
Message-ID: <530421.rc3431167518@nixpkgs.nixlore.dev>
In-Reply-To: <530421.patch.e701169bd8a5@nixpkgs.nixlore.dev>
References: <530421@nixpkgs.nixlore.dev> <530421.patch.e701169bd8a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530421#discussion_r3431167518
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysail/default.nix b/pkgs/development/python-modules/pysail/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +      package = pysail;
> +    };
> +  };
> +
> +  meta = {
> +    description = "Python bindings for Sail, a Spark-compatible compute engine on Apache Arrow and DataFusion";
> +    homepage = "https://github.com/lakehq/sail";
> +    changelog = "https://github.com/lakehq/sail/blob/v${finalAttrs.version}/docs/reference/changelog/index.md";

```suggestion
    changelog = "https://github.com/lakehq/sail/blob/${finalAttrs.src.tag}/docs/reference/changelog/index.md";
```
