From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: document pkgs.callPackage and friends
Date: Mon, 09 Nov 2026 18:57:08 +0000
Message-ID: <506597.rc4516695485@nixpkgs.nixlore.dev>
In-Reply-To: <506597.rc4237844557@nixpkgs.nixlore.dev>
References: <506597@nixpkgs.nixlore.dev> <506597.rc4237844557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506597#discussion_r4516695485
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/splice.nix b/pkgs/top-level/splice.nix
> @@ -116,10 +116,99 @@ in
> [...]
> +    ```
> +    callPackage :: ((AttrSet -> a) | Path) -> AttrSet -> a
> +    ```
> +  */
>    callPackage = pkgs.newScope { };
> 
> +  /**
> +    Like `callPackage`, but for a function that returns an attribute

These docs aren't built so I can't
