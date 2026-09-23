From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bolt-launcher: patch to allow nixpkgs-update
Date: Wed, 23 Sep 2026 22:57:58 +0000
Message-ID: <554527.rc4088135625@nixpkgs.nixlore.dev>
In-Reply-To: <554527.patch.9803f69478c9@nixpkgs.nixlore.dev>
References: <554527@nixpkgs.nixlore.dev> <554527.patch.9803f69478c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554527#discussion_r4088135625
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bolt-launcher/package.nix b/pkgs/by-name/bo/bolt-launcher/package.nix
> @@ -111,6 +111,8 @@ in
>  buildFHSEnv {
>    inherit (bolt) pname version;
>  
> +  passthru.originalSrc = bolt.src;
> +

```suggestion

```
