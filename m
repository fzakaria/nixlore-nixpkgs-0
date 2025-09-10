From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lixPackageSets.lix_2_9{1,2}: drop
Date: Wed, 10 Sep 2025 19:11:49 +0000
Message-ID: <426260.rc2337672040@nixpkgs.nixlore.dev>
In-Reply-To: <426260.patch.db848140ebc7@nixpkgs.nixlore.dev>
References: <426260@nixpkgs.nixlore.dev> <426260.patch.db848140ebc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426260#discussion_r2337672040
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
> @@ -279,7 +198,6 @@ lib.makeExtensible (self: {
>            self.${version}.lix;
>      in
>      lib.dontRecurseIntoAttrs {
> -      lix_2_91 = mkAlias "lix_2_91";

Dropping this made me wonder about whether we should add aliases-style information for users.
Any opinions from nixpkgs developers?
cc @emilazy
