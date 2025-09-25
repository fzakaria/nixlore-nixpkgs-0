From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] irmago: init at 0.19.0
Date: Thu, 25 Sep 2025 10:20:22 +0000
Message-ID: <445965.rc2378568867@nixpkgs.nixlore.dev>
In-Reply-To: <445965.patch.58a1559ccd17@nixpkgs.nixlore.dev>
References: <445965@nixpkgs.nixlore.dev> <445965.patch.58a1559ccd17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445965#discussion_r2378568867
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ir/irmago/package.nix b/pkgs/by-name/ir/irmago/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    description = "IRMA implementation in Go";
> +    homepage = "https://docs.yivi.app/irma-cli";
> +    license = lib.licenses.asl20;
> +    mainProgram = "irmago";
> +    maintainers = with lib.maintainers; [
> +      jorritvanderheide
> +    ];
> +    platforms = lib.platforms.linux;

the upstream builds the program not only for Linux, so you can delete this line
```suggestion
```
(Go builder sets it to whatever platforms Golang is capable to build for)
