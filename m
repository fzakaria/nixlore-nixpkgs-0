From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixfmt-tree: set pname and version
Date: Fri, 06 Feb 2026 23:48:55 +0000
Message-ID: <487791.rc2776460771@nixpkgs.nixlore.dev>
In-Reply-To: <487791.rc2776436329@nixpkgs.nixlore.dev>
References: <487791@nixpkgs.nixlore.dev> <487791.rc2776436329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487791#discussion_r2776460771
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixfmt-tree/package.nix b/pkgs/by-name/ni/nixfmt-tree/package.nix
> @@ -55,6 +55,8 @@ let
>    };
>  in
>  treefmtWithConfig.overrideAttrs {
> +  pname = "nixfmt-tree";

This is part of an effort to make all packages having `pname` + `version`. There is not less than 5000 packages where this is not followed (so ~3.8%).
I've set `version` to `lib.trivial.version` since this is meant to be versionless
