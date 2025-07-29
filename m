From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushell: 0.105.1 -> 0.106.1
Date: Tue, 29 Jul 2025 09:09:08 +0000
Message-ID: <427953.rc2239085974@nixpkgs.nixlore.dev>
In-Reply-To: <427953.patch.04373fcda4d1@nixpkgs.nixlore.dev>
References: <427953@nixpkgs.nixlore.dev> <427953.patch.04373fcda4d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427953#discussion_r2239085974
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nushell/default.nix b/pkgs/shells/nushell/default.nix
> @@ -57,6 +57,8 @@ rustPlatform.buildRustPackage {
>    buildNoDefaultFeatures = !withDefaultFeatures;
>    buildFeatures = additionalFeatures [ ];
>  
> +  __darwinAllowLocalNetworking = true;

Maybe not needed after all, sorry 😅

Let's see what others say
