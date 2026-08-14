From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flclash: 0.8.94 -> 0.8.95
Date: Fri, 14 Aug 2026 12:17:10 +0000
Message-ID: <552592.rc3783543429@nixpkgs.nixlore.dev>
In-Reply-To: <552592.patch.68f29c621968@nixpkgs.nixlore.dev>
References: <552592@nixpkgs.nixlore.dev> <552592.patch.68f29c621968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552592#discussion_r3783543429
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flclash/package.nix b/pkgs/by-name/fl/flclash/package.nix
> @@ -119,6 +119,9 @@ flutter344.buildFlutterApplication {
>    ];
>  
>    customSourceBuilders = {
> +    sqlcipher_flutter_libs = { src, ... }: src;
> +    sqlite3_flutter_libs = { src, ... }: src;
> +

Why is this needed?
