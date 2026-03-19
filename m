From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Thu, 19 Mar 2026 14:33:19 +0000
Message-ID: <446307.c4090574827@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-4090574827
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To keep you up to do date: I'm writing a test for this kind of crowdsec setup:
```nix
{ ... }:
{
  services.crowdsec = {
    enable = true;
  };
};
```
which already seems to create some issues, lol (https://emojis.tornaxo7.de/peepoCrying.png).
