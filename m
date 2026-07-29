From: "Lunitur" <Lunitur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/moonshine: init
Date: Wed, 29 Jul 2026 14:47:01 +0000
Message-ID: <544393.rc3675377816@nixpkgs.nixlore.dev>
In-Reply-To: <544393.rc3636708745@nixpkgs.nixlore.dev>
References: <544393@nixpkgs.nixlore.dev> <544393.rc3636708745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544393#discussion_r3675377816
X-GitHub-Login: Lunitur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/moonshine.nix b/nixos/modules/services/networking/moonshine.nix
> @@ -0,0 +1,180 @@
> [...]
> +      allowedUDPPorts = [
> +        5353
> +        47998
> +        47999
> +        48000
> +        48002
> +        48010
> +      ];

There are recommended ports to open by Moonlight/Sunshine. Not really sure if Moonshine needs them all, didn't check the source code.
