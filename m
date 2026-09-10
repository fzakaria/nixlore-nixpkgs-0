From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beszel: 0.18.7 -> 0.20.0
Date: Thu, 10 Sep 2026 18:46:05 +0000
Message-ID: <561555.rc3982395817@nixpkgs.nixlore.dev>
In-Reply-To: <561555.rc3982181545@nixpkgs.nixlore.dev>
References: <561555@nixpkgs.nixlore.dev> <561555.rc3982181545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561555#discussion_r3982395817
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beszel/package.nix b/pkgs/by-name/be/beszel/package.nix
> @@ -53,22 +52,15 @@ buildGo126Module (finalAttrs: {
> [...]
> +  vendorHash = "sha256-HhkqTQpmf8EQ9/fJN56OTovI+Zufxxy/tuNH6Z+mxC4=";
>  
>    preBuild = ''
>      mkdir -p internal/site/dist
>      cp -r ${finalAttrs.webui}/* internal/site/dist
>    '';
>  
> +  doCheck = false;

Agree
