From: "nolith" <nolith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] localstack: 4.13.0 -> 2026.8.2
Date: Sat, 07 Nov 2026 11:51:52 +0000
Message-ID: <582741.rc4501582518@nixpkgs.nixlore.dev>
In-Reply-To: <582741.patch.c904a114cd94@nixpkgs.nixlore.dev>
References: <582741@nixpkgs.nixlore.dev> <582741.patch.c904a114cd94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582741#discussion_r4501582518
X-GitHub-Login: nolith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/localstack/package.nix b/pkgs/by-name/lo/localstack/package.nix
> @@ -67,10 +66,10 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
>    '';
>  
>    meta = {
> -    description = "Fully functional local Cloud stack";
> +    description = "Fully functional local Cloud stack (legacy CLI)";
>      homepage = "https://github.com/localstack/localstack";
>      license = lib.licenses.asl20;

From https://blog.localstack.cloud/the-road-ahead-for-localstack/ I cannot understand if the license is still accurate
