From: "rumlenordstroem" <rumlenordstroem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] memos: 0.25.3 -> 0.26.1
Date: Mon, 06 Apr 2026 11:30:50 +0000
Message-ID: <489384.rc3039212334@nixpkgs.nixlore.dev>
In-Reply-To: <489384.rc3004859658@nixpkgs.nixlore.dev>
References: <489384@nixpkgs.nixlore.dev> <489384.rc3004859658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489384#discussion_r3039212334
X-GitHub-Login: rumlenordstroem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/memos.nix b/nixos/modules/services/misc/memos.nix
> @@ -1,198 +1,182 @@
> [...]
> +          RestrictSUIDSGID = true;
> +        };
> +      };
> +    };
> +
>      users.users = lib.mkIf (cfg.user == "memos") {
> -      ${cfg.user} = {
> -        description = lib.mkDefault "Memos service user";

Hmm, I don't remember. I probably thought it was more clean and similar to how other service modules were written.
