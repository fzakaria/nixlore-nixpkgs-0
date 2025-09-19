From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RFC] emanote: remove at 1.4.0.0
Date: Fri, 19 Sep 2025 13:04:29 +0000
Message-ID: <444083.rc2362821689@nixpkgs.nixlore.dev>
In-Reply-To: <444083.patch.ec5a9db64aae@nixpkgs.nixlore.dev>
References: <444083@nixpkgs.nixlore.dev> <444083.patch.ec5a9db64aae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444083#discussion_r2362821689
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -824,6 +824,7 @@ mapAliases {
>    emacsNativeComp = emacs; # Added 2022-06-08
>    emacsWithPackages = throw "'emacsWithPackages' has been renamed to/replaced by 'emacs.pkgs.withPackages'"; # Converted to throw 2024-10-17
>    emacsPackages = emacs.pkgs; # Added 2025-03-02
> +  emanote = throw "'emanote' has been removed due to lack of a maintainer"; # Added 2025-09-18

```suggestion
  emanote = throw "'emanote' has been removed due to lack of a Nixpkgs maintainer"; # Added 2025-09-18
```

I know it's somewhat implied, but let's be unambiguous, as upstream is maintained.
