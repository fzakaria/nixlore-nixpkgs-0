From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome: fix compilation for esp-idf framework devices
Date: Mon, 13 Oct 2025 19:39:29 +0000
Message-ID: <451760.rc2427178137@nixpkgs.nixlore.dev>
In-Reply-To: <451760.patch.58ff8a7e7213@nixpkgs.nixlore.dev>
References: <451760@nixpkgs.nixlore.dev> <451760.patch.58ff8a7e7213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451760#discussion_r2427178137
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/es/esphome/package.nix b/pkgs/by-name/es/esphome/package.nix
> @@ -26,7 +24,7 @@ let
>            tag = "v${version}";
>            hash = "sha256-9nH6xROVpmI+iTKXfwv2Ar1PAmWbEunI3HO0pZyK6Rg=";
>          };
> -        build-system = with self; [ setuptools ];
> +        build-system = with super; [ setuptools ];

```suggestion
        build-system = with self; [ setuptools ];
```
