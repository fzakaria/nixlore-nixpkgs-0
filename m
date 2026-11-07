From: "lonerOrz" <lonerOrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/55] treewide: use cacert setup hook
Date: Sat, 07 Nov 2026 00:44:43 +0000
Message-ID: <582104.rc4499149169@nixpkgs.nixlore.dev>
In-Reply-To: <582104.rc4498214494@nixpkgs.nixlore.dev>
References: <582104@nixpkgs.nixlore.dev> <582104.rc4498214494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582104#discussion_r4499149169
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/datadog-pup/package.nix b/pkgs/by-name/da/datadog-pup/package.nix
> @@ -51,9 +51,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>  
>    doInstallCheck = true;
>  
> -  preCheck = ''

all done
