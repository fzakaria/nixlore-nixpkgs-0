From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace "yes" else "no" usages to lib.boolToYesNo
Date: Fri, 12 Sep 2025 17:37:22 +0000
Message-ID: <442387.rc2345013574@nixpkgs.nixlore.dev>
In-Reply-To: <442387.patch.80f12557f586@nixpkgs.nixlore.dev>
References: <442387@nixpkgs.nixlore.dev> <442387.patch.80f12557f586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442387#discussion_r2345013574
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/stunnel.nix b/nixos/modules/services/networking/stunnel.nix
> @@ -7,7 +7,6 @@
>  let
>  
>    cfg = config.services.stunnel;
> -  yesNo = val: if val then "yes" else "no";

was this just unused?
