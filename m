From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kiwix-serve: init module
Date: Thu, 05 Mar 2026 22:20:15 +0000
Message-ID: <496047.rc2892685664@nixpkgs.nixlore.dev>
In-Reply-To: <496047.patch.8c6fb9a75252@nixpkgs.nixlore.dev>
References: <496047@nixpkgs.nixlore.dev> <496047.patch.8c6fb9a75252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496047#discussion_r2892685664
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/kiwix-serve.nix b/nixos/modules/services/misc/kiwix-serve.nix
> @@ -0,0 +1,186 @@
> [...]
> +    ];
> +
> +    systemd.services.kiwix-serve =
> +      let
> +        library = mkLibrary cfg.library;
> +      in
> +      {
> +        description = "ZIM file HTTP server";

```suggestion
        description = "ZIM file HTTP server";
        documentation = [ "https://kiwix-tools.readthedocs.io/en/latest/kiwix-serve.html" ];
```
