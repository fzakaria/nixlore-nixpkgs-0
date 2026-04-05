From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidndk-pkgs: add aarch64-darwin support
Date: Sun, 05 Apr 2026 22:52:31 +0000
Message-ID: <505820.rc3037457891@nixpkgs.nixlore.dev>
In-Reply-To: <505820.rc3035620610@nixpkgs.nixlore.dev>
References: <505820@nixpkgs.nixlore.dev> <505820.rc3035620610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505820#discussion_r3037457891
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix b/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
> @@ -30,6 +30,9 @@ let
>        x86_64-unknown-linux-gnu = {
>          double = "linux-x86_64";
>        };
> +      arm64-apple-darwin = {
> +        double = "darwin-x86_64";

+1 on the comment.
