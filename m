From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/codechecker-server: init
Date: Tue, 14 Jul 2026 00:58:56 +0000
Message-ID: <541618.rc3575328423@nixpkgs.nixlore.dev>
In-Reply-To: <541618.patch.062353d9448c@nixpkgs.nixlore.dev>
References: <541618@nixpkgs.nixlore.dev> <541618.patch.062353d9448c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541618#discussion_r3575328423
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/codechecker-server.nix b/nixos/modules/services/misc/codechecker-server.nix
> @@ -0,0 +1,161 @@
> [...]
> +
> +        stateDir = lib.mkOption {
> +          type = lib.types.path;
> +          default = "/var/lib/codechecker-server";
> +          description = "";
> +        };
> +
> +        verbosity = lib.mkOption {

Is this verbosity of the scans or the daemon?
