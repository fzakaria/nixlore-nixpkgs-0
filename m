From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixVersions.stable: nix_2_28 -> nix_2_31
Date: Wed, 24 Dec 2025 20:22:35 +0000
Message-ID: <440681.c3690459495@nixpkgs.nixlore.dev>
In-Reply-To: <440681@nixpkgs.nixlore.dev>
References: <440681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440681#issuecomment-3690459495
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The overriding interface has changed, since componentized builds:

```nix
nixVersions.nix_2_31.overrideScope (final: prev: { nix-store = prev.nix-store.override { withAWS = false; }; })
```
