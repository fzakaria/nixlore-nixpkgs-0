From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] inventree-part-import: init at 1.9.2
Date: Mon, 11 May 2026 07:42:34 +0000
Message-ID: <485482.rc3217090405@nixpkgs.nixlore.dev>
In-Reply-To: <485482.patch.702e4ef699b2@nixpkgs.nixlore.dev>
References: <485482@nixpkgs.nixlore.dev> <485482.patch.702e4ef699b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485482#discussion_r3217090405
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mouser/default.nix b/pkgs/development/python-modules/mouser/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    # Search tests require an API key and network access
> +    "search"
> +  ];
> +
> +  meta = {
> +    description = "Mouser Python API";
> +    homepage = "https://github.com/sparkmicro/mouser-api";
> +    changelog = "https://github.com/sparkmicro/mouser-api/releases/tag/${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/sparkmicro/mouser-api/releases/tag/${finalAttrs.src.tag}";
```
