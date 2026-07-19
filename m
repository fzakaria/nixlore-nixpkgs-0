From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: Use security.pki.caBundle to automatically accept self-signed certificates
Date: Sun, 19 Jul 2026 07:49:11 +0000
Message-ID: <541608.rc3610141217@nixpkgs.nixlore.dev>
In-Reply-To: <541608.rc3574631745@nixpkgs.nixlore.dev>
References: <541608@nixpkgs.nixlore.dev> <541608.rc3574631745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541608#discussion_r3610141217
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -24,6 +24,7 @@ let
>      GRANIAN_HOST = cfg.address;
>      GRANIAN_PORT = toString cfg.port;
>      GRANIAN_WORKERS_KILL_TIMEOUT = "60";
> +    REQUESTS_CA_BUNDLE = config.security.pki.caBundle;

Ooops, no idea what my keyboard did there :sweat_smile:

Edit: Fixed
