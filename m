From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] context7-mcp: 2.1.6 -> 2.1.7
Date: Thu, 09 Apr 2026 03:58:39 +0000
Message-ID: <507353.rc3055394634@nixpkgs.nixlore.dev>
In-Reply-To: <507353.patch.aae94c5c77ff@nixpkgs.nixlore.dev>
References: <507353@nixpkgs.nixlore.dev> <507353.patch.aae94c5c77ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507353#discussion_r3055394634
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/context7-mcp/package.nix b/pkgs/by-name/co/context7-mcp/package.nix
> @@ -92,6 +79,6 @@ stdenv.mkDerivation (finalAttrs: {
>      license = lib.licenses.mit;
>      maintainers = with lib.maintainers; [ arunoruto ];
>      mainProgram = "context7-mcp";
> -    platforms = with lib.platforms; linux ++ darwin;
> +    platforms = lib.platforms.unix;

does it support other unix platforms as well? or was this thinking unix covered only linux and darwin?
