From: "Nivalux" <Nivalux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.hid-fanatecff: add meta.broken
Date: Thu, 12 Feb 2026 17:24:14 +0000
Message-ID: <489855.c3892289869@nixpkgs.nixlore.dev>
In-Reply-To: <489855@nixpkgs.nixlore.dev>
References: <489855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489855#issuecomment-3892289869
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran these commands, to check if it marks them correctly:

```
nix-instantiate --eval -A linuxKernel.packages.linux_6_1.hid-fanatecff.meta.broken
false

nix-instantiate --eval -A linuxKernel.packages.linux_6_6.hid-fanatecff.meta.broken
false

nix-instantiate --eval -A linuxKernel.packages.linux_5_15.hid-fanatecff.meta.broken
true
```
