From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] irsim: init at 9.7.119
Date: Wed, 27 Aug 2025 21:56:21 +0000
Message-ID: <437679.rc2305376436@nixpkgs.nixlore.dev>
In-Reply-To: <437679.patch.ef8e1526867e@nixpkgs.nixlore.dev>
References: <437679@nixpkgs.nixlore.dev> <437679.patch.ef8e1526867e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437679#discussion_r2305376436
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ir/irsim/package.nix b/pkgs/by-name/ir/irsim/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  NIX_CFLAGS_COMPILE = "-Wno-implicit-function-declaration -Wno-implicit-int";
> +
> +  meta = with lib; {
> +    description = "VLSI switch-level simulator";
> +    homepage = "http://opencircuitdesign.com/irsim/";
> +    license = licenses.gpl2Only;
> +    maintainers = with maintainers; [ dezash ];
> +  };

```suggestion
  meta = {
    description = "VLSI switch-level simulator";
    homepage = "http://opencircuitdesign.com/irsim/";
    license = lib.licenses.gpl2Only;
    maintainers = with lib.maintainers; [ dezash ];
  };
```
