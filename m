From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] binwalk2,python3Packages.binwalk-full: init at 2.4.3
Date: Sun, 11 Jan 2026 20:18:04 +0000
Message-ID: <469982.c3735680329@nixpkgs.nixlore.dev>
In-Reply-To: <469982@nixpkgs.nixlore.dev>
References: <469982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469982#issuecomment-3735680329
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is software being marked as EOL, whilst the newer version of the software is objectively inferior to the previous. Should we go through and remove everything else that is also marked as EOL by the creators, but is still used by people actively?

If you ask the security team then yes. While I don't always agree with their tempo and persistence, I don't think we should add new software that is already EOL.

> Binwalk v2 works on Python3, and unless they somehow still haven't gotten to full feature-parity by the time Python3 gets removed from nixpkgs, then I think we can consider removing binwalk v2 again.

But they do not keep up with dependency updates and over time we probably collect workarounds and patches for various dependencies.

> Sure, that is indeed an option - but I don't see how I would ever convince anyone I know to switch to NixOS if I have to spend half an hour explaining to them how they can get the old version of binwalk on their system AND also use the new version of binwalk at the same time without any issues.

```
nix shell github:nixos/nixpkgs/nixos-25.05#binwalk (or in whatever release it was)
```

> Then, what would you suggest the alternative to be? As of yet, the repo is still there - the same could go for any other package where the maintainer feels like deleting the repository of a well-functioning and used piece of open source software.

But for any other package the maintainer did not announce it. Doing so pretty well shows that it could be gone any moment.
