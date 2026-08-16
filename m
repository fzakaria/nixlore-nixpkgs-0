From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] {nixos, nixos/tests}/traefik: re-refactor traefik, update tests
Date: Sun, 16 Aug 2026 19:37:50 +0000
Message-ID: <490985.rc3792652654@nixpkgs.nixlore.dev>
In-Reply-To: <490985.patch.5aa43c8d38fd@nixpkgs.nixlore.dev>
References: <490985@nixpkgs.nixlore.dev> <490985.patch.5aa43c8d38fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490985#discussion_r3792652654
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
> @@ -495,7 +485,7 @@ in
>            };
>          };
>        };
> -      dynamicConfigOptions = {
> +      routing.files."pangolin".settings = {

```suggestion
      routing.extraFiles."pangolin".settings = {
```
This attribute was renamed in my PR
