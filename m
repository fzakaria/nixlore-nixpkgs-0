From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update patchance 1.1.0 to 1.4.0
Date: Thu, 18 Jun 2026 23:41:26 +0000
Message-ID: <533120.rc3439490803@nixpkgs.nixlore.dev>
In-Reply-To: <533120.r4529175637@nixpkgs.nixlore.dev>
References: <533120@nixpkgs.nixlore.dev> <533120.r4529175637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533120#discussion_r3439490803
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -280,6 +280,10 @@ mapAliases {
>    iotawattpy = ha-iotawattpy; # added 2025-07-06
>    ipython_genutils = throw "'ipython_genutils' has been renamed to/replaced by 'ipython-genutils'"; # Converted to throw 2025-10-29
>    itanium_demangler = throw "'itanium_demangler' has been renamed to/replaced by 'itanium-demangler'"; # Converted to throw 2025-10-29
> +  jack = jack-client;
> +  JACK-Client = jack-client;
> +  jack_client = jack-client;
> +  jackclient = jack-client;

Please remove these lines as none of `jack`,`JACK-Client`, `jack_client`, `jackclient` is previously provided by nixpkgs.
