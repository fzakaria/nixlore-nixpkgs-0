From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magpie: init at 0.1.1290
Date: Mon, 19 Oct 2026 06:35:24 +0000
Message-ID: <575839.rc4310945241@nixpkgs.nixlore.dev>
In-Reply-To: <575839.patch.6010c68c6ffe@nixpkgs.nixlore.dev>
References: <575839@nixpkgs.nixlore.dev> <575839.patch.6010c68c6ffe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575839#discussion_r4310945241
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8763,6 +8763,13 @@ with pkgs;
> [...]
>    };
>  
> +  inherit
> +    ({
> +      magpie-cli = callPackage ../by-name/ma/magpie/package.nix { withGui = false; };
> +    })
> +    magpie-cli
> +    ;

Why would you do this?

```suggestion
  magpie-cli = callPackage ../by-name/ma/magpie/package.nix { withGui = false; };
```
