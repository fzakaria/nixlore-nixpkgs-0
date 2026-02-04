From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pyroscope: init
Date: Wed, 04 Feb 2026 23:15:16 +0000
Message-ID: <434658.rc2766371317@nixpkgs.nixlore.dev>
In-Reply-To: <434658.patch.8d367a5f2b3c@nixpkgs.nixlore.dev>
References: <434658@nixpkgs.nixlore.dev> <434658.patch.8d367a5f2b3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434658#discussion_r2766371317
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/pyroscope.nix b/nixos/modules/services/monitoring/pyroscope.nix
> @@ -0,0 +1,110 @@
> [...]
> +      default = null;
> +      description = "Specify a path to a configuration file that Pyroscope should use.";
> +    };
> +
> +    extraFlags = lib.mkOption {
> +      type = lib.types.listOf lib.types.str;
> +      default = [ ];
> +      description = "Additional flags to pass to the `ExecStart=` in `pyroscope.service`.";

```suggestion
      description = "Additional arguments to pass to pyroscope.";
```
