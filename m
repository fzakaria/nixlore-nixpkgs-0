From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/syncthing-relay: Support private relays
Date: Tue, 28 Jul 2026 15:38:17 +0000
Message-ID: <541149.rc3666977730@nixpkgs.nixlore.dev>
In-Reply-To: <541149.patch.71fc318ebca9@nixpkgs.nixlore.dev>
References: <541149@nixpkgs.nixlore.dev> <541149.patch.71fc318ebca9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541149#discussion_r3666977730
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing-relay.nix b/nixos/modules/services/networking/syncthing-relay.nix
> @@ -48,20 +60,26 @@ in
> [...]
> +      type = types.nullOr types.port;
>        default = 22070;
>        description = ''
>          Port to listen on for serving the relay status API. This port should be
>          added to `networking.firewall.allowedTCPPorts`.
> +
> +        Set `statusPort` and `statusListenAddress` to `null` to disable the
> +        status API.

Unsure how strict Nixpkgs is with its Markdown dialect, but should something like

https://github.com/NixOS/nixpkgs/blob/b935fd564326603822f0b853f095c64085ba3f39/doc/README.md?plain=1#L140

be used?
