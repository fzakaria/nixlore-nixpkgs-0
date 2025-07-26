From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.attrsets.filterAttrs: Add tips / guidance
Date: Sat, 26 Jul 2025 10:11:15 +0000
Message-ID: <428330.rc2232833656@nixpkgs.nixlore.dev>
In-Reply-To: <428330.rc2232788539@nixpkgs.nixlore.dev>
References: <428330@nixpkgs.nixlore.dev> <428330.rc2232788539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428330#discussion_r2232833656
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -633,6 +633,14 @@ rec {
>  
>      : Predicate taking an attribute name and an attribute value, which returns `true` to include the attribute, or `false` to exclude the attribute.
>  
> +      💡 If possible, decide on `name` first and on `value` only if necessary.

I could change it to `:::{.tip}` but that renders even worse in the terminal.
