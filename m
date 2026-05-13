From: "betaigeuze" <betaigeuze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/crowdsec: journalctl datasources stop immediately when PrivateUsers=true hides the systemd-journal group
Date: Wed, 13 May 2026 14:58:53 +0000
Message-ID: <509038.c4442346408@nixpkgs.nixlore.dev>
In-Reply-To: <509038@nixpkgs.nixlore.dev>
References: <509038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509038#issuecomment-4442346408
X-GitHub-Login: betaigeuze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried your workaround @alirezamirsepassi , using 
```
systemd.services.crowdsec.serviceConfig.SupplementaryGroups = [ "systemd-journal" ];
```

but I still have the same issue - seeing an empty list of acquisition metrics.
Any idea what else is going on here?

Unfortunately #446307 is still stuck in review-limbo.

@TornaxO7 is there anything one can do to make this move forward?
