From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mitmdump: init module
Date: Wed, 07 Oct 2026 12:26:25 +0000
Message-ID: <430912.rc4206844928@nixpkgs.nixlore.dev>
In-Reply-To: <430912.patch.d1a85fa112f9@nixpkgs.nixlore.dev>
References: <430912@nixpkgs.nixlore.dev> <430912.patch.d1a85fa112f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430912#discussion_r4206844928
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mitmdump/manual.md b/nixos/modules/services/networking/mitmdump/manual.md
> @@ -0,0 +1,200 @@
> [...]
> +    enabledAddons = [ config.services.mitmdump.addons.logger ];
> +  };
> +}
> +```
> +
> +### Fine Grained Logger {#module-services-mitmdump-addons-logger}
> +
> +The Fine Grained Logger addon is found under `services.mitmproxy.addons.logger`.

Why not show this as part of the example? 
The example below is half complete, could be deduplicated with the stuff above.
It shows the same addon twice. If you show how to use the logger, that also demonstrates how to add a plugin in general.

I'd suggest to match the flow of the example above:

1. Say what to do. (To enable X: )
2. The example
3. Say why it works, and further things
