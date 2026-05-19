From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mise: 2026.5.6 -> 2026.5.11
Date: Tue, 19 May 2026 08:48:35 +0000
Message-ID: <520035.rc3264910876@nixpkgs.nixlore.dev>
In-Reply-To: <520035.patch.91cabd286f8c@nixpkgs.nixlore.dev>
References: <520035@nixpkgs.nixlore.dev> <520035.patch.91cabd286f8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520035#discussion_r3264910876
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mise/package.nix b/pkgs/by-name/mi/mise/package.nix
> @@ -22,16 +22,16 @@
>  
>  rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "mise";
> -  version = "2026.5.6";

hey, please keep commit count minimal. All updates can be merged into 1
