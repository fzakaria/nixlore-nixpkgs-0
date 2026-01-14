From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] peertubePlugins, peertubePlugins.akismet: init
Date: Wed, 14 Jan 2026 19:11:38 +0000
Message-ID: <474874.c3751169932@nixpkgs.nixlore.dev>
In-Reply-To: <474874@nixpkgs.nixlore.dev>
References: <474874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474874#issuecomment-3751169932
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Good point. Do you think the [module's plugin support](https://github.com/ngi-nix/ngipkgs/blob/4e4cf896b2758507800f69693a2a4349921096b1/projects/PeerTube/services/peertube/module.nix) is in a good state to be included in Nixpkgs?

https://github.com/ngi-nix/projects/issues/1377:
> This is currently implemented, but needs further improvements that are blocked by https://github.com/Chocobozzz/PeerTube/issues/6428. That issue is blocked by https://github.com/Chocobozzz/PeerTube/pull/6898, which isn't expected to be worked on until at least the end of 2025.

It seems that the pnpm switch [did happen](https://github.com/Chocobozzz/PeerTube/pull/6898#issuecomment-3284350450) by the end of 2025, so now https://github.com/Chocobozzz/PeerTube/pull/6548 needs to get worked on again. Once that's done/merged (which the peertube person seems happy to support), the improvements to the ngipkgs module can be made for it to be ready for nixpkgs
