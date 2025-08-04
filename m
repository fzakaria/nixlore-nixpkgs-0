From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: standardize descriptions according to style guide
Date: Mon, 04 Aug 2025 07:48:39 +0000
Message-ID: <430180.rc2250690801@nixpkgs.nixlore.dev>
In-Reply-To: <430180.patch.a4e756ed03b1@nixpkgs.nixlore.dev>
References: <430180@nixpkgs.nixlore.dev> <430180.patch.a4e756ed03b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430180#discussion_r2250690801
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libiscsi/package.nix b/pkgs/by-name/li/libiscsi/package.nix
> @@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
>    };
>  
>    meta = with lib; {
> -    description = "iscsi client library and utilities";
> +    description = "Iscsi client library and utilities";

```suggestion
    description = "iSCSI client library and utilities";
```

(even though it starts with a lowercase letter this seems to be fine, because it's part of that name - see for example Wikipedia, which uses the same, even at the beginning of sentences: https://en.wikipedia.org/wiki/ISCSI)
