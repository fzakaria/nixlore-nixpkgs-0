From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] incus: 6.23.0 -> 7.0.0; incus-lts: 6.0.6-unstable-2026-03-27 -> 7.0.0
Date: Sat, 02 May 2026 13:15:16 +0000
Message-ID: <515853.rc3176667662@nixpkgs.nixlore.dev>
In-Reply-To: <515853.rc3176649097@nixpkgs.nixlore.dev>
References: <515853@nixpkgs.nixlore.dev> <515853.rc3176649097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515853#discussion_r3176667662
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/incus.nix b/nixos/modules/virtualisation/incus.nix
> @@ -77,6 +77,10 @@ let
>      ++ lib.optionals (lib.versionAtLeast cfg.package.version "6.11.0") [
>        lego
>      ]
> +    ++ lib.optionals (lib.versionOlder cfg.package.version "7.0.0") [

I've kept it in for now because i'm as of yet undecided whether we'll really get incus-lts bumped to 7.0 in time for 26.05.
I know this PR attempts that and i really don't want to stick with 6.0. But who knows whether there will be stuff which prevents us from actually following through with that.
But yeah, i would also like it more to just drop it.
