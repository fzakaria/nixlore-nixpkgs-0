From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] update netbird server modules
Date: Tue, 24 Mar 2026 17:30:54 +0000
Message-ID: <487367.rc2983202842@nixpkgs.nixlore.dev>
In-Reply-To: <487367.patch.bd2963283196@nixpkgs.nixlore.dev>
References: <487367@nixpkgs.nixlore.dev> <487367.patch.bd2963283196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487367#discussion_r2983202842
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird.nix b/nixos/modules/services/networking/netbird.nix
> @@ -180,6 +182,190 @@ in
> [...]
> +
> +              debug.anonymizeLogs = mkOption {
> +                type = bool;
> +                default = false;
> +                description = "Anonymize sensitive information in logs.";
> +              };
> +
> +              extraEnvironment = mkOption {

Is there a reason why you declare all these options? If not I would think an generic RFC 42 style ´settings´ option would keep the module smaller.
