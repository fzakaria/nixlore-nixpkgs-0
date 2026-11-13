From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/snapserver: add dbus config for avahi
Date: Fri, 13 Nov 2026 16:58:24 +0000
Message-ID: <548066.rc4566204615@nixpkgs.nixlore.dev>
In-Reply-To: <548066.patch.47a7c1608eba@nixpkgs.nixlore.dev>
References: <548066@nixpkgs.nixlore.dev> <548066.patch.47a7c1608eba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548066#discussion_r4566204615
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/snapserver.nix b/nixos/modules/services/audio/snapserver.nix
> @@ -255,6 +256,25 @@ in
> [...]
> +          <policy group="avahi-snapserver">
> +              <allow send_destination="org.freedesktop.Avahi"/>
> +              <allow receive_sender="org.freedesktop.Avahi"/>
> +          </policy>
> +        </busconfig>
> +      '')
> +    ];
>    };

Should we not gate those and also the group behind avahi being enabled?
