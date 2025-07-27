From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixseparatedebuginfod2: init package and module
Date: Sun, 27 Jul 2025 18:08:37 +0000
Message-ID: <428845.rc2234081224@nixpkgs.nixlore.dev>
In-Reply-To: <428845.patch.ca548d4da903@nixpkgs.nixlore.dev>
References: <428845@nixpkgs.nixlore.dev> <428845.patch.ca548d4da903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428845#discussion_r2234081224
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/debug-info.nix b/nixos/modules/config/debug-info.nix
> @@ -23,18 +28,40 @@
> [...]
>  
> +    environment.debuginfodServers = lib.mkOption {
> +      type = lib.types.listOf lib.types.str;
> +      default = [ ];
> +      description = ''
> +        List of urls of debuginfod servers for tools like {command}`gdb` and {command}`valgrind` to use.
> +
> +        Independent of {option}`environment.enableDebugInfo`.

```suggestion
        Unrelated to {option}`environment.enableDebugInfo`.
```

Wondering if that wording makes a little more sense.
