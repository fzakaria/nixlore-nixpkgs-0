From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.licenses: add compound licenses
Date: Sun, 07 Dec 2025 18:26:15 +0000
Message-ID: <468378.rc2596502008@nixpkgs.nixlore.dev>
In-Reply-To: <468378.rc2595362700@nixpkgs.nixlore.dev>
References: <468378@nixpkgs.nixlore.dev> <468378.rc2595362700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468378#discussion_r2596502008
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses/licenses.nix b/lib/licenses/licenses.nix
> @@ -21,6 +21,7 @@ let
>          deprecated
>          redistributable
>          ;
> +      type = "simple";

It might also be, but you can easily test for yourself that the repl thinks of `pkgs.hello` as a drv but if you update it to some other `.type` as an attrset. See also its interaction with `lib.isDerivation`.
