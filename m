From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud-spreed-signaling: init module
Date: Sun, 30 Nov 2025 22:18:35 +0000
Message-ID: <458884.rc2575009999@nixpkgs.nixlore.dev>
In-Reply-To: <458884.rc2574799199@nixpkgs.nixlore.dev>
References: <458884@nixpkgs.nixlore.dev> <458884.rc2574799199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458884#discussion_r2575009999
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nextcloud-spreed-signaling.nix b/nixos/modules/services/networking/nextcloud-spreed-signaling.nix
> @@ -0,0 +1,569 @@
> [...]
> +            clients = mkSecretOptions {
> +              name = "internalsecret";
> +              path = "clients";
> +              description = ''
> +                Shared secret for connections from internal clients.
> +                This must be the same value as configured in the respective internal services.
> +              '';
> +            };

You're right, my bad. I had those mixed up. I'm not actually with which service "internalsecret" comes into play; the upstream doc isn't very upfront about that. All I know is the server doesn't start without it, so :shrug:
