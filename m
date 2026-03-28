From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] memos: 0.25.3 -> 0.26.1
Date: Sat, 28 Mar 2026 13:56:47 +0000
Message-ID: <489384.rc3004859464@nixpkgs.nixlore.dev>
In-Reply-To: <489384.patch.249bd94ca8e6@nixpkgs.nixlore.dev>
References: <489384@nixpkgs.nixlore.dev> <489384.patch.249bd94ca8e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489384#discussion_r3004859464
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/memos.nix b/nixos/modules/services/misc/memos.nix
> @@ -1,198 +1,182 @@
> [...]
> +          RestrictNamespaces = true;
> +          RestrictRealtime = true;
> +          RestrictSUIDSGID = true;
> +        };
> +      };
> +    };
> +
>      users.users = lib.mkIf (cfg.user == "memos") {

Is there a specific reason for not creating the user when not the default?
