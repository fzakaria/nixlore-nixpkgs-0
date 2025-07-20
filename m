From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ryujinx: remove; ryubing: remove
Date: Sun, 20 Jul 2025 14:34:52 +0000
Message-ID: <425950.c3094573076@nixpkgs.nixlore.dev>
In-Reply-To: <425950@nixpkgs.nixlore.dev>
References: <425950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425950#issuecomment-3094573076
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's still packaged in other repos/distros, and Valve was hit with virtually the same DMCA notice (well it was actually a prior warning because it was before it's release) for Dolphin about "illegal circumvention" and use of "proprietary cryptographic keys" but we still package [dolphin-emu](https://search.nixos.org/packages?channel=25.05&show=dolphin-emu&from=0&size=50&sort=relevance&type=packages&query=dolphin).

The difference with Yuzu is the team settled a lawsuit with Nintendo, and while the injunction is between Nintendo and Tropic Haze, it's easier to also comply. But I don't believe there's actual legal determinations that Nintendo's claims qualify as violation of the Digital Millennium Copyright Act.

Ryubing/Ryujinx require validation that you own a modded switch with access to "your own" unique prod keys before answering any support questions in their help channel on discord, which I consider to be a good method of combating piracy.

> 4. No piracy discussion or demonstrations of any kind, including third party online services. Support will be denied to any participants, and you might even get banned on sight if it's an egregious enough offense.

https://github.com/user-attachments/assets/0dddc3c0-133a-4928-bf4c-ad3796d8c728

https://github.com/LotP1/SwitchVerifier
