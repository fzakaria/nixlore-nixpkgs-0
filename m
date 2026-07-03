From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.graphite-web: 1.1.10-unstable-2025-02-24 -> 1.2.1-pre2
Date: Fri, 03 Jul 2026 18:01:51 +0000
Message-ID: <527340.rc3521321409@nixpkgs.nixlore.dev>
In-Reply-To: <527340.patch.59a8fc346afd@nixpkgs.nixlore.dev>
References: <527340@nixpkgs.nixlore.dev> <527340.patch.59a8fc346afd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527340#discussion_r3521321409
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/graphite-web/default.nix b/pkgs/development/python-modules/graphite-web/default.nix
> @@ -31,16 +35,25 @@
> [...]
> -    hash = "sha256-TxsQPhnI5WhQvKKkDEYZ8xnyg/qf+N9Icej6d6A0jC0=";
> +    tag = "1.2.1-pre2";
> +    hash = "sha256-2C5iWn5/BoX0OPT/UQO94V1oZ/xiRzgoipp0551dnpM=";
>    };
>  
> +  patches = [
> +    # https://github.com/graphite-project/graphite-web/pull/2914
> +    (fetchpatch {

could you please vendor the patch as it's not merged yet.
