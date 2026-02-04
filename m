From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pyroscope: init
Date: Wed, 04 Feb 2026 23:33:39 +0000
Message-ID: <434658.rc2766411588@nixpkgs.nixlore.dev>
In-Reply-To: <434658.rc2766374546@nixpkgs.nixlore.dev>
References: <434658@nixpkgs.nixlore.dev> <434658.rc2766374546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434658#discussion_r2766411588
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/pyroscope.nix b/nixos/modules/services/monitoring/pyroscope.nix
> @@ -0,0 +1,110 @@
> [...]
> +      type = lib.types.submodule {
> +        freeformType = settingsFormat.type;
> +        options = {
> +          server = {
> +            http_listen_address = lib.mkOption {
> +              type = lib.types.str;
> +              default = "";
> +              description = "The server listen address";

Should be 127.0.0.1, I'll default it to that
