From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] interstellar: 0.11.1 -> 0.11.2
Date: Wed, 15 Apr 2026 19:19:58 +0000
Message-ID: <508181.rc3088835197@nixpkgs.nixlore.dev>
In-Reply-To: <508181.rc3086374126@nixpkgs.nixlore.dev>
References: <508181@nixpkgs.nixlore.dev> <508181.rc3086374126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508181#discussion_r3088835197
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/interstellar/package.nix b/pkgs/by-name/in/interstellar/package.nix
> @@ -13,25 +14,40 @@
> [...]
> -flutter338.buildFlutterApplication {
> -  inherit pname version src;
>  
>    pubspecLock = lib.importJSON ./pubspec.lock.json;
>  
>    gitHashes = lib.importJSON ./git-hashes.json;
>  
> +  patches = [ ./emoji_builder.patch ];

There is no problem with the upstream code.
