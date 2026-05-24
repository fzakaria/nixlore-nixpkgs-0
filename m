From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/autokuma: init module
Date: Sun, 24 May 2026 19:51:00 +0000
Message-ID: <509610.rc3295214755@nixpkgs.nixlore.dev>
In-Reply-To: <509610.patch.2d25e7db1721@nixpkgs.nixlore.dev>
References: <509610@nixpkgs.nixlore.dev> <509610.patch.2d25e7db1721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509610#discussion_r3295214755
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/autokuma.nix b/nixos/modules/services/monitoring/autokuma.nix
> @@ -0,0 +1,198 @@
> [...]
> +    };
> +    environmentFile = lib.mkOption {
> +      type = lib.types.oneOf [
> +        lib.types.str
> +        (lib.types.listOf lib.types.str)
> +      ];
> +      default = "";
> +      description = "file with environment variables passed to the systemd service, see systemd documentation for format";

```suggestion
      description = "List of files with environment variables passed to the systemd service, see See {manpage}`systemd.exec(5)` for details on the format.";
```
