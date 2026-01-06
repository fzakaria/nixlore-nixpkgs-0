From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crowdsec-firewall-bouncer: use cscli from the nix store instead of /run/current-system/sw/bin
Date: Tue, 06 Jan 2026 14:21:18 +0000
Message-ID: <476312.c3714885940@nixpkgs.nixlore.dev>
In-Reply-To: <476312@nixpkgs.nixlore.dev>
References: <476312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476312#issuecomment-3714885940
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks. I also needed to add "/var/lib/private/crowdsec" to the ReadWritePaths

Hm... may I ask if you try to remove the whole `ReadWritePath` block? I don't use that in the `crowdsec` service and I think that the `/var/lib/crowdsec` in the `ReadWritePath` is the culprit why you need that.
