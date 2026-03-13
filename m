From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phpExtensions.openswoole: 25.2.0 -> 26.2.0, disable for php < 8.3, enable for php 8.5
Date: Fri, 13 Mar 2026 13:28:25 +0000
Message-ID: <497505.rc2931205968@nixpkgs.nixlore.dev>
In-Reply-To: <497505.patch.184b05012c90@nixpkgs.nixlore.dev>
References: <497505@nixpkgs.nixlore.dev> <497505.patch.184b05012c90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497505#discussion_r2931205968
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/openswoole/default.nix b/pkgs/development/php-packages/openswoole/default.nix
> @@ -19,7 +19,7 @@ buildPecl {
>      owner = "openswoole";
>      repo = "swoole-src";
>      rev = "v${version}";

```suggestion
    tag = "v${version}";
```
