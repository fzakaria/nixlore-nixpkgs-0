From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: add missing default to domain
Date: Mon, 01 Sep 2025 14:43:47 +0000
Message-ID: <439217.rc2314147561@nixpkgs.nixlore.dev>
In-Reply-To: <439217.patch.e97d6a77e16b@nixpkgs.nixlore.dev>
References: <439217@nixpkgs.nixlore.dev> <439217.patch.e97d6a77e16b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439217#discussion_r2314147561
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -329,6 +329,7 @@ in
>  
>      domain = lib.mkOption {
>        type = lib.types.str;
> +      default = "";

Should this be null instead?
