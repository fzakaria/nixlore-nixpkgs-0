From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/opengist: init module
Date: Tue, 14 Oct 2025 04:07:09 +0000
Message-ID: <428674.rc2427856461@nixpkgs.nixlore.dev>
In-Reply-To: <428674.rc2425539895@nixpkgs.nixlore.dev>
References: <428674@nixpkgs.nixlore.dev> <428674.rc2425539895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428674#discussion_r2427856461
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/opengist.nix b/nixos/modules/services/development/opengist.nix
> @@ -0,0 +1,184 @@
> [...]
> +            log-output = lib.mkOption {
> +              default = "stdout";
> +              description = "Logging output format.";
> +              type = lib.types.str;
> +              example = "file";
> +            };
> +            opengist-home = lib.mkOption {
> +              default = "/var/lib/opengist";

What is the use-case?  This is the first time I am reading about this option.  It is not clear to me what problem is solved by adding `systemd.tmpfiles.settings` to opengist.
