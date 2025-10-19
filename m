From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/patroni: remove dead code
Date: Sun, 19 Oct 2025 13:44:32 +0000
Message-ID: <437693.rc2443320463@nixpkgs.nixlore.dev>
In-Reply-To: <437693.patch.302721d5b2ba@nixpkgs.nixlore.dev>
References: <437693@nixpkgs.nixlore.dev> <437693.patch.302721d5b2ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437693#discussion_r2443320463
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/patroni/default.nix b/nixos/modules/services/cluster/patroni/default.nix
> @@ -117,17 +117,6 @@ in
>        '';
>      };
>  
> -    otherNodesIps = lib.mkOption {

Could you add a `mkRemovedOptionModule` to `imports`?
