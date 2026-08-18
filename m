From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aurral: init at 2.8.0
Date: Tue, 18 Aug 2026 09:48:43 +0000
Message-ID: <552984.rc3802935995@nixpkgs.nixlore.dev>
In-Reply-To: <552984.rc3801744815@nixpkgs.nixlore.dev>
References: <552984@nixpkgs.nixlore.dev> <552984.rc3801744815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552984#discussion_r3802935995
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/aurral.nix b/nixos/modules/services/misc/aurral.nix
> @@ -0,0 +1,171 @@
> [...]
> +        MemoryDenyWriteExecute = false;
> +      };
> +    };
> +
> +    users.users = lib.mkIf (cfg.user == "aurral") {
> +      aurral = {
> +        group = cfg.group;
> +        uid = config.ids.uids.aurral;

Sure, probably fine
