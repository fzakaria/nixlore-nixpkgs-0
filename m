From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-auditable: 0.7.2 -> 0.7.5
Date: Thu, 11 Jun 2026 15:11:44 +0000
Message-ID: <522350.rc3397046055@nixpkgs.nixlore.dev>
In-Reply-To: <522350.rc3393630517@nixpkgs.nixlore.dev>
References: <522350@nixpkgs.nixlore.dev> <522350.rc3393630517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522350#discussion_r3397046055
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-auditable/builder.nix b/pkgs/by-name/ca/cargo-auditable/builder.nix
> @@ -16,11 +16,14 @@ lib.extendMkDerivation {
> [...]
> +      passthru ? { },
>        ...
>      }:
>      {
>        inherit auditable pname;
>  
> +      __structuredAttrs = true;
> +

It's not, but it also just migrates it to the preferred format.
