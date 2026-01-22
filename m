From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/traefik: refactor
Date: Thu, 22 Jan 2026 21:07:24 +0000
Message-ID: <482512.rc2718634685@nixpkgs.nixlore.dev>
In-Reply-To: <482512.patch.3191e450f298@nixpkgs.nixlore.dev>
References: <482512@nixpkgs.nixlore.dev> <482512.patch.3191e450f298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482512#discussion_r2718634685
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
> @@ -471,7 +468,7 @@ in
>            };
>          };
>        };
> -      dynamicConfigOptions = {
> +      dynamic.files."pangolin".settings = {

I've never used pangolin before, so I'll leave it up to you - just wanted to point out that this forces users to use `dynamic.files.*` and not `dynamic.file` or `dynamic.settings` (if we bring that back). I don't have context though, so it's up to you whether that's a concern.
