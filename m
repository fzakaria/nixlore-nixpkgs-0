From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/jellystat: init module
Date: Tue, 10 Nov 2026 01:05:51 +0000
Message-ID: <552946.rc4519891591@nixpkgs.nixlore.dev>
In-Reply-To: <552946.rc4513430726@nixpkgs.nixlore.dev>
References: <552946@nixpkgs.nixlore.dev> <552946.rc4513430726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552946#discussion_r4519891591
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/jellystat.nix b/nixos/modules/services/misc/jellystat.nix
> @@ -0,0 +1,287 @@
> [...]
> +          cfg.dataDir
> +          "${cfg.dataDir}/backups"
> +          "${cfg.dataDir}/env"
> +        ]
> +        (_: {
> +          d = {
> +            inherit (cfg) user group;
> +            mode = "0750";

not seen this before, but after looking into it, I added the colon, should now let users change the permissions as needed
