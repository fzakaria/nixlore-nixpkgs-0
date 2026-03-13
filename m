From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gz-cmake: 4.2.0 -> 5.0.0, gz-utils: 3.1.1 -> 4.0.0
Date: Fri, 13 Mar 2026 21:36:48 +0000
Message-ID: <467775.rc2933879395@nixpkgs.nixlore.dev>
In-Reply-To: <467775.patch.800e1a312920@nixpkgs.nixlore.dev>
References: <467775@nixpkgs.nixlore.dev> <467775.patch.800e1a312920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467775#discussion_r2933879395
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-utils/package.nix b/pkgs/by-name/gz/gz-utils/package.nix
> @@ -5,7 +5,7 @@
>  
>    # nativeBuildInputs
>    cmake,
> -  gz-cmake,
> +  gz-cmake, # currently, gz-utils is dependent on gz-cmake

```suggestion
  gz-cmake,
```

You don't need the comment, it's implied by `gz-cmake` being in the inputs.
