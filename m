From: "pizzapim" <pizzapim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bind: fix listenOnPort option
Date: Sun, 22 Feb 2026 11:10:27 +0000
Message-ID: <455222.rc2837612614@nixpkgs.nixlore.dev>
In-Reply-To: <455222.patch.fa252e8eb5ad@nixpkgs.nixlore.dev>
References: <455222@nixpkgs.nixlore.dev> <455222.patch.fa252e8eb5ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455222#discussion_r2837612614
X-GitHub-Login: pizzapim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/bind.nix b/nixos/tests/bind.nix
> @@ -1,30 +1,57 @@
> [...]
> +        enable = true;
> +
> +        extraOptions = "empty-zones-enable no;";
> +        inherit zones;
> +      };
> +    };
> +
> +    machineNonDefaultPortt = {

```suggestion
    machineNonDefaultPort = {
```
