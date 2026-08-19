From: "mayl" <mayl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sd-card.nix: `systemd.services.expand-root-partition.script` might fail
Date: Wed, 19 Aug 2026 13:23:57 +0000
Message-ID: <554294.c5342761962@nixpkgs.nixlore.dev>
In-Reply-To: <554294@nixpkgs.nixlore.dev>
References: <554294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554294#issuecomment-5342761962
X-GitHub-Login: mayl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is frustrating.  I wish I still had the system that gave me problems with the old MAJ:MIN way to see if this works in that case.  The issue I had that promoted my PR was a little different.  "MIN" would usually, but not always corresponded to the partition number that should expand.  Is there any chance that would happen here?

There still seems like there must be _some_ race condition since eventually PARTN gives the right answer, just not with udev apparently...

Sorry my PR messed this up for you...
