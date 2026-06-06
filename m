From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] satty: 0.20.1 -> 0.21.1
Date: Sat, 06 Jun 2026 09:51:11 +0000
Message-ID: <528651.rc3367096048@nixpkgs.nixlore.dev>
In-Reply-To: <528651.patch.c6124f5ab1c1@nixpkgs.nixlore.dev>
References: <528651@nixpkgs.nixlore.dev> <528651.patch.c6124f5ab1c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528651#discussion_r3367096048
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/satty/package.nix b/pkgs/by-name/sa/satty/package.nix
> @@ -17,16 +17,22 @@
> [...]
>  
> -  cargoHash = "sha256-/WewpLpBmD4XnjwY7NmzbglYGNKmgMLjg1pvUdqEIwo=";
> +  cargoHash = "sha256-Oavfb2Jp9WO0eaT5TqRwSxU3+rm9lBxwuWTWnc2CnZ0=";
> +
> +  # generate shell completions into the `completions/` dir.
> +  # reference: https://github.com/Satty-org/Satty/blob/main/build.rs#L21
> +  # also generate man file into `man` dir.
> +  # reference: https://github.com/Satty-org/Satty/blob/main/build.rs#L39

```suggestion
  # Generate shell completions and man file
```
