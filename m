From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Sun, 22 Mar 2026 11:08:44 +0000
Message-ID: <446307.c4106023672@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-4106023672
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What bothers me a bit is the following output from `crowdsec-firewall-bouncer` from the test:
```
crowdsec-full # [   15.139229] cs-firewall-bouncer[1130]: time="2026-03-22T11:07:56Z" level=info msg="Deleting rule : /nix/store/s657hsrj1cknm7c4cbi87f6w7f3mlv11-iptables-1.8.11/bin/iptables -D INPUT -j CROWDSEC_CHAIN"
crowdsec-full # [   15.143506] cs-firewall-bouncer[1130]: time="2026-03-22T11:07:56Z" level=error msg="error while removing rule : exit status 2 --> iptables v1.8.11 (nf_tables): Chain 'CROWDSEC_CHAIN' does not exist\nTry `iptables -h' or 'iptables --help' for more information.\n"
```
looks a bit sus, not gonna lie. Any ideas about this?
