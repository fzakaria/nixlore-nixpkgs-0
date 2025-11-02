From: "greedoftheendless" <greedoftheendless@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wifitui : init at 0.7.1
Date: Sun, 02 Nov 2025 19:31:58 +0000
Message-ID: <452665.rc2484969331@nixpkgs.nixlore.dev>
In-Reply-To: <452665.rc2484953033@nixpkgs.nixlore.dev>
References: <452665@nixpkgs.nixlore.dev> <452665.rc2484953033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452665#discussion_r2484969331
X-GitHub-Login: greedoftheendless
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wifitui/package.nix b/pkgs/by-name/wi/wifitui/package.nix
> @@ -0,0 +1,28 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +}:
> +buildGoModule rec {
> +  pname = "wifitui";
> +  version = "0.5.0";

 ok so far the build works. there is no hash error from my side(i meant the updated hash). 
 
 commit squash will be done ASAP
