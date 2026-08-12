From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kvrocks: init
Date: Wed, 12 Aug 2026 08:56:52 +0000
Message-ID: <511659.rc3764968633@nixpkgs.nixlore.dev>
In-Reply-To: <511659.rc3759673637@nixpkgs.nixlore.dev>
References: <511659@nixpkgs.nixlore.dev> <511659.rc3759673637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511659#discussion_r3764968633
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/kvrocks.nix b/nixos/modules/services/databases/kvrocks.nix
> @@ -0,0 +1,247 @@
> [...]
> +
> +      group = lib.mkOption {
> +        type = lib.types.str;
> +        default = "kvrocks";
> +        description = "Group under which kvrocks runs.";
> +      };
> +
> +      listenStream = lib.mkOption {

I found that `bind`/`socket-fd` can be set with `unixsocket`, so I made some adjustments.
