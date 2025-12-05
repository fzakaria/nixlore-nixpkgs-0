From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: fix cygwin build
Date: Fri, 05 Dec 2025 20:26:57 +0000
Message-ID: <468144.rc2593902769@nixpkgs.nixlore.dev>
In-Reply-To: <468144.patch.8c7629b824ae@nixpkgs.nixlore.dev>
References: <468144@nixpkgs.nixlore.dev> <468144.patch.8c7629b824ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468144#discussion_r2593902769
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
> @@ -63,7 +65,9 @@ let
>          inherit hash;
>        };
>  
> -      inherit patches;
> +      patches =
> +        # https://cygwin.com/cgit/cygwin-packages/openssl/plain/openssl-3.0.18-skip-dllmain-detach.patch?id=219272d762128451822755e80a61db5557428598

```suggestion
        # https://cygwin.com/cgit/cygwin-packages/openssl/plain/openssl-3.0.18-skip-dllmain-detach.patch?id=219272d762128451822755e80a61db5557428598
        # and also https://github.com/openssl/openssl/pull/29321
```
