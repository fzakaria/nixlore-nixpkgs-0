From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Tue, 24 Mar 2026 22:02:50 +0000
Message-ID: <446307.c4121693127@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-4121693127
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried out 899baeddf1f1600d9eb57382d041c3b34f098534 and, other than I had to manually restart crowdsec-setup and crowdsec-firewall-bouncer-register, the services look like they're running smoothly.

I also noticed:

- no cscli completions
- `cscli hubtest list` Error: cscli hubtest list: unable to load hubtest: while creating data dir: mkdir /.cache: read-only file system
- `cscli setup` Error: cscli setup: open /var/lib/crowdsec/data/detect.yaml: no such file or directory
