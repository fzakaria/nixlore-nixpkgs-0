From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Sat, 02 May 2026 08:15:14 +0000
Message-ID: <446307.c4363387504@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-4363387504
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried wiping and restoring the configuration and data directory with systemd-tmpfiles --create to no avail.

@poperigby wait, so you did
```bash
sudo systemctl stop crowdsec.service
sudo rm -rf /etc/crowdsec /var/lib/crowdsec
sudo nixos-rebuild test
```
right?
