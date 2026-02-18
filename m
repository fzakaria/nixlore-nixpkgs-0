From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] inventree-part-import: init at 1.9.2
Date: Wed, 18 Feb 2026 08:40:37 +0000
Message-ID: <485482.rc2821044263@nixpkgs.nixlore.dev>
In-Reply-To: <485482.patch.702e4ef699b2@nixpkgs.nixlore.dev>
References: <485482@nixpkgs.nixlore.dev> <485482.patch.702e4ef699b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485482#discussion_r2821044263
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mouser/default.nix b/pkgs/development/python-modules/mouser/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  # Search tests require an API key and network access
> +  disabledTests = [
> +    "search"
> +  ];
> +
> +  meta = {
> +    description = "Mouser Python API";
> +    homepage = "https://github.com/sparkmicro/mouser-api";

```suggestion
    homepage = "https://github.com/sparkmicro/mouser-api";
    changelog = "https://github.com/sparkmicro/mouser-api/releases/tag/${finalAttrs.version}"
```
