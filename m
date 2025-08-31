From: "M0ustach3" <M0ustach3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/memos: init module
Date: Sun, 31 Aug 2025 10:21:05 +0000
Message-ID: <426687.rc2312391217@nixpkgs.nixlore.dev>
In-Reply-To: <426687.rc2312032272@nixpkgs.nixlore.dev>
References: <426687@nixpkgs.nixlore.dev> <426687.rc2312032272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426687#discussion_r2312391217
X-GitHub-Login: M0ustach3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/memos.nix b/nixos/modules/services/misc/memos.nix
> @@ -0,0 +1,197 @@
> [...]
> +    services.memos.settings = lib.mkDefault {
> +      MEMOS_MODE = "prod";
> +      MEMOS_ADDR = "127.0.0.1";
> +      MEMOS_PORT = "5230";
> +      MEMOS_DATA = cfg.dataDir;
> +      MEMOS_DRIVER = "sqlite";
> +      MEMOS_INSTANCE_URL = "http://localhost:5230";
> +    };

As for defining the explicit values for the settings, I'd like to follow your previous advice about maintaining this module. I'd like it to kinda live his life by being as generic as possible, so that even If I'm not extremely reactive, people will still be able to use the module without going through the whole PR process and such. I can of course modify If you think this is better : I don't have as much experience as you have in Nix !
