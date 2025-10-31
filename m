From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] amazon-q-cli: 1.18.1 -> 1.19.4
Date: Fri, 31 Oct 2025 06:15:46 +0000
Message-ID: <456265.rc2480267017@nixpkgs.nixlore.dev>
In-Reply-To: <456265.patch.c96ec11802a6@nixpkgs.nixlore.dev>
References: <456265@nixpkgs.nixlore.dev> <456265.patch.c96ec11802a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456265#discussion_r2480267017
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amazon-q-cli/package.nix b/pkgs/by-name/am/amazon-q-cli/package.nix
> @@ -8,22 +8,22 @@
> [...]
>    passthru.updateScript = nix-update-script { };
>  
>    src = fetchFromGitHub {
>      owner = "aws";
>      repo = "amazon-q-developer-cli";
> -    tag = finalAttrs.version;
> -    hash = "sha256-wAcxXDEadPgyb3OpQXWxOEX3AMtf0ubx0J/H9Iff+rk=";
> +    tag = "v${finalAttrs.version}";

It appears 1.18.x has special(wrong?) tags 👍

https://github.com/user-attachments/assets/57ba85d5-6133-4187-b87d-405f64b1f408
