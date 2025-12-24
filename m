From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixVersions.stable: nix_2_28 -> nix_2_31
Date: Wed, 24 Dec 2025 20:40:41 +0000
Message-ID: <440681.c3690474698@nixpkgs.nixlore.dev>
In-Reply-To: <440681@nixpkgs.nixlore.dev>
References: <440681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440681#issuecomment-3690474698
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xokdvium not working this variant:
```
  nixpkgs.overlays = [
    nix = pkgs.nixVersions.nix_2_31.overrideScope (final: prev: { nix-store = prev.nix-store.override { withAWS = false; }; })
  ];
```

Or am I doing something wrong.
