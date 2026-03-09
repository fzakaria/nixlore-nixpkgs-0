From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readeck: 0.21.5 -> 0.22.2
Date: Mon, 09 Mar 2026 11:12:09 +0000
Message-ID: <496524.c4022993028@nixpkgs.nixlore.dev>
In-Reply-To: <496524@nixpkgs.nixlore.dev>
References: <496524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496524#issuecomment-4022993028
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the src hash is wrong:
```
error: hash mismatch in fixed-output derivation '/nix/store/2hnlfmnj2z6784325dclms025dcnazp0-source.drv':
         specified: sha256-jXrRhbqiA5WZg6kwFju5K07JuUWZu8etsRK/XXz/nT4=
            got:    sha256-a4H/BMZTfx9lSJNMkbg5cPvBWsTFXxuk51WiscLRozg=
```
Maybe they retagged later?
