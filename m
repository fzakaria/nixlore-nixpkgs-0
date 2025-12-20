From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Create bore nixos module
Date: Sat, 20 Dec 2025 23:49:58 +0000
Message-ID: <472353.rc2637442195@nixpkgs.nixlore.dev>
In-Reply-To: <472353.r3601373867@nixpkgs.nixlore.dev>
References: <472353@nixpkgs.nixlore.dev> <472353.r3601373867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472353#discussion_r2637442195
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bore/local/options.nix b/nixos/modules/services/networking/bore/local/options.nix
> @@ -0,0 +1,58 @@
> [...]
> +    };
> +
> +    remote-port = mkOption {
> +      type = port;
> +      default = 0;
> +      description = ''
> +        Optional port on the remote server to select. (If set to 0, a random
> +        available port will be assigned by the remote server.)

Nit: [one sentence per line](https://github.com/NixOS/nixpkgs/blob/master/doc/README.md#one-sentence-per-line)


```suggestion
        Optional port on the remote server to select.
        (If set to 0, a random available port will be assigned by the remote server.)
```
