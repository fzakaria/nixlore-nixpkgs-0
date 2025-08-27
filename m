From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.attrsets.genAttrs': init
Date: Wed, 27 Aug 2025 07:23:59 +0000
Message-ID: <436434.rc2303106671@nixpkgs.nixlore.dev>
In-Reply-To: <436434.patch.301abe827ba5@nixpkgs.nixlore.dev>
References: <436434@nixpkgs.nixlore.dev> <436434.patch.301abe827ba5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436434#discussion_r2303106671
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -1218,6 +1218,39 @@ rec {
>    */
>    genAttrs = names: f: listToAttrs (map (n: nameValuePair n (f n)) names);

I think this should this be implemented in terms of `genAttrs'` then?
