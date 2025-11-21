From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sylkserver: init module
Date: Fri, 21 Nov 2025 07:09:13 +0000
Message-ID: <463656.rc2548765437@nixpkgs.nixlore.dev>
In-Reply-To: <463656.patch.b943a178fb6b@nixpkgs.nixlore.dev>
References: <463656@nixpkgs.nixlore.dev> <463656.patch.b943a178fb6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463656#discussion_r2548765437
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/sylkserver.nix b/nixos/tests/sylkserver.nix
> @@ -0,0 +1,84 @@
> [...]
> +
> +      services.sylkserver.settings.config.SIP.local_ip = "0.0.0.0";
> +      services.sylkserver.settings.config.SIP.local_tcp_port = ports.sip;
> +
> +      services.sylkserver.settings.xmppgateway.general.local_ip = "0.0.0.0";
> +      services.sylkserver.settings.xmppgateway.general.local_port = ports.xmpp;
> +
> +      # TODO:

There are some TODOs in this file, are they required to be solved before merging?
