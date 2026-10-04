From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/treewide: use `lib.getExe` or `lib.getExe'` when possible
Date: Sun, 04 Oct 2026 14:36:42 +0000
Message-ID: <567511.rc4178086284@nixpkgs.nixlore.dev>
In-Reply-To: <567511.rc4174786818@nixpkgs.nixlore.dev>
References: <567511@nixpkgs.nixlore.dev> <567511.rc4174786818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567511#discussion_r4178086284
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
> @@ -29,7 +29,7 @@ merging is handled.
>  `types.pathInStore`
>  
>  :   A path that is contained in the Nix store. This can be a top-level store
> -    path like `pkgs.hello` or a descendant like `"${pkgs.hello}/bin/hello"`.
> +    path like `pkgs.hello` or a descendant like `lib.getExe pkgs.hello`.

I agree with your comments, and it was one of my concerns when making these changes. I have clarified a bit in both of these places.

In this one specifically, I'm torn between having `lib.getExe` come first or second tho, but I followed your suggestion for now.
