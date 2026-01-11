From: "JollyDevelopment" <JollyDevelopment@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tribler: init module
Date: Sun, 11 Jan 2026 16:42:29 +0000
Message-ID: <472113.rc2679868389@nixpkgs.nixlore.dev>
In-Reply-To: <472113.rc2669803490@nixpkgs.nixlore.dev>
References: <472113@nixpkgs.nixlore.dev> <472113.rc2669803490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472113#discussion_r2679868389
X-GitHub-Login: JollyDevelopment
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/tribler.nix b/nixos/modules/services/web-apps/tribler.nix
> @@ -0,0 +1,115 @@
> [...]
> +
> +      apiKey = mkOption {
> +        description = ''
> +          API Key for API. If set, add '?key=<yourkeyhere>' to end of web-gui url.
> +          ex: http://localhost:10099/ui/#/downloads/all?key=<yourkeyhere>.'';
> +        default = "";
> +        type = types.str;
> +      };

switched to reading from a file.
