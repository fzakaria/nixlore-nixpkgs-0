From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.lua-resty-http: add lua-resty-string to fix runtime
Date: Tue, 17 Nov 2026 08:18:05 +0000
Message-ID: <589353.rc4596967497@nixpkgs.nixlore.dev>
In-Reply-To: <589353.rc4596771566@nixpkgs.nixlore.dev>
References: <589353@nixpkgs.nixlore.dev> <589353.rc4596771566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589353#discussion_r4596967497
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
> @@ -2485,6 +2486,10 @@ final: prev: {
>          hash = "sha256-3rHm44vLIT9cHIQa5EHbwdmB/KVaLl/RbvLgNsnYwc4=";
>        };
>  
> +      propagatedBuildInputs = [

moved it there.
