From: "DNKYr" <DNKYr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bootdev-cli: 1.26.0 -> 1.28.0
Date: Tue, 07 Apr 2026 20:43:42 +0000
Message-ID: <507674.rc3047761527@nixpkgs.nixlore.dev>
In-Reply-To: <507674.rc3047382971@nixpkgs.nixlore.dev>
References: <507674@nixpkgs.nixlore.dev> <507674.rc3047382971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507674#discussion_r3047761527
X-GitHub-Login: DNKYr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bootdev-cli/package.nix b/pkgs/by-name/bo/bootdev-cli/package.nix
> @@ -11,13 +11,13 @@
> [...]
>      owner = "bootdotdev";
>      repo = "bootdev";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-hr8mqnX4mv6P8WpXCpP678lLUaanUu6X4jL5GJeBdzo=";
> +    hash = "sha256-sBPId1wEsIG1E+sf+pbqfz0xW0+PHVAoRYTkFLXpWOU=";
>    };
>  
>    vendorHash = "sha256-ZDioEU5uPCkd+kC83cLlpgzyOsnpj2S7N+lQgsQb8uY=";

I first build it with lib.fakeHash and this is the build result I got:
https://github.com/user-attachments/assets/a8509d04-7ebb-4042-b625-15129fb46c20

I think the hash is different from the previous version.
