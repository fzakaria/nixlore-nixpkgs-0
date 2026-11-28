From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chatgpt: add meta.mainDarwinApp
Date: Sat, 28 Nov 2026 08:22:03 +0000
Message-ID: <594478.rc4726185471@nixpkgs.nixlore.dev>
In-Reply-To: <594478.patch.aabff99da743@nixpkgs.nixlore.dev>
References: <594478@nixpkgs.nixlore.dev> <594478.patch.aabff99da743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594478#discussion_r4726185471
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chatgpt/package.nix b/pkgs/by-name/ch/chatgpt/package.nix
> @@ -312,6 +312,7 @@ stdenv.mkDerivation (finalAttrs: {
>    };
>  
>    meta = {
> +    mainDarwinApp = "ChatGPT.app";

Nit: Would it make sense to move this near `mainProgram`?
