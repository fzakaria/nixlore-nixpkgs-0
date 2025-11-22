From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud-spreed-signaling: init module
Date: Sat, 22 Nov 2025 13:09:55 +0000
Message-ID: <458884.rc2553130878@nixpkgs.nixlore.dev>
In-Reply-To: <458884.patch.fd676936a36e@nixpkgs.nixlore.dev>
References: <458884@nixpkgs.nixlore.dev> <458884.patch.fd676936a36e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458884#discussion_r2553130878
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nextcloud-spreed-signaling.nix b/nixos/modules/services/networking/nextcloud-spreed-signaling.nix
> @@ -0,0 +1,517 @@
> [...]
> +          }
> +          // (mkSecretOptions {
> +            name = "secret";
> +            path = "backends.<name>";
> +            description = ''
> +              Shared secret for requests from and to the backend servers.
> +
> +              This must be the same value as configured in the nextcloud admin UI.

```suggestion
              This must be the same value as configured in the Nextcloud Talk admin settings.
```
