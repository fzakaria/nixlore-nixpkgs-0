From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Thu, 19 Mar 2026 18:22:43 +0000
Message-ID: <446307.c4092334112@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-4092334112
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, according to my local test with the following setup:
```nix
      { ... }:
      {
        services = {
          # for `cscli hub update`
          resolved.enable = true;

          crowdsec.enable = true;
        };
      };
```
a fresh VM seems to start successfully now. However, it would be nice to have that test inside `nixos` itself (see https://discourse.nixos.org/t/how-to-add-network-tests/76374). I hope someone knows an answer for this. This could then also be combined with tests with the crowdsec-firewall-module etc. Would be really neat to have in my opinion.

@gaelj could you please try the latest changes in your setup please? I removed some things in the setup script but I don't know if I may removed/changed too much https://emojis.tornaxo7.de/peepoShy.gif
