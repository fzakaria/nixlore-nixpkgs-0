From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dpigs: grep-status: command not found
Date: Fri, 03 Oct 2025 22:30:50 +0000
Message-ID: <447545.c3367421017@nixpkgs.nixlore.dev>
In-Reply-To: <447545@nixpkgs.nixlore.dev>
References: <447545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447545#issuecomment-3367421017
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package `debian-goodies` is missing the dependency `dctrl-tools`, that contains the executable `grep-status`.
However `dctrl-tools` isn't available trough nixpkgs.

I've managed to package it and update `debian-goodies`, with that `dpigs` works.
I'll make a PR to init the package, then another to push the update to `debian-goodies`.
