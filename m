From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dxmt: init at 0.80
Date: Sat, 13 Jun 2026 23:33:19 +0000
Message-ID: <519111.c4700111341@nixpkgs.nixlore.dev>
In-Reply-To: <519111@nixpkgs.nixlore.dev>
References: <519111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519111#issuecomment-4700111341
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From [About the Rosetta translation environment](https://developer.apple.com/documentation/apple-silicon/about-the-rosetta-translation-environment) (emphasis mine):

> Rosetta was designed to make the transition to Apple silicon easier, and will be available through macOS 27 — as a general-purpose tool for Intel apps to help developers complete the migration of their apps. Beyond this timeframe, **we will keep a subset of Rosetta functionality** aimed at supporting older unmaintained gaming titles, that rely on Intel-based frameworks.
> macOS 27 directly integrates support for Intel binary translation, without needing to install Rosetta. This enables support for Intel Linux binaries running in ARM virtual machines (VMs) as well as Intel Linux containers. For more on information on Intel machine code translation and Linux VMs, see [Running Intel Binaries in Linux VMs](https://developer.apple.com/documentation/Virtualization/running-intel-binaries-in-linux-vms).

Given that (a limited subset of) Rosetta support will stick around in newer versions of macOS, I still think DXMT is a good candidate for inclusion in nixpkgs.
In the worst case we drop support for it and that's the end of it—seems to me the pros outweigh the cons.
