From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.3.3 -> 6.4.3
Date: Wed, 06 Aug 2025 02:05:40 +0000
Message-ID: <427944.rc2255695305@nixpkgs.nixlore.dev>
In-Reply-To: <427944.rc2233891955@nixpkgs.nixlore.dev>
References: <427944@nixpkgs.nixlore.dev> <427944.rc2233891955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427944#discussion_r2255695305
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/llvm/default.nix b/pkgs/development/rocm-modules/6/llvm/default.nix
> @@ -443,6 +465,7 @@ rec {
>          relative = "compiler-rt";
>        })
>      ];
> +    hardeningDisable = [ "fortify" ];

Thanks, applied!
