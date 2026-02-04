From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Wed, 04 Feb 2026 22:05:58 +0000
Message-ID: <446307.c3849984503@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-3849984503
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
     crowdsec = {
        enable = true;
        package = pkgs.callPackage (import /home/tornax/projects/nixpkgs/pkgs/by-name/cr/crowdsec/package.nix) { };
      };
```
ok, this one works completely fine on my machine.
