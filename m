From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bootdev-cli: 1.26.0 -> 1.28.0
Date: Tue, 07 Apr 2026 19:27:14 +0000
Message-ID: <507674.rc3047382971@nixpkgs.nixlore.dev>
In-Reply-To: <507674.patch.162ee0fca40e@nixpkgs.nixlore.dev>
References: <507674@nixpkgs.nixlore.dev> <507674.patch.162ee0fca40e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507674#discussion_r3047382971
X-GitHub-Login: MiniHarinn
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

Usually, when bumping any package, this hash would change too, but in some cases it doesn’t. Can you double-check?
