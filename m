From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] peertubePlugins, peertubePlugins.akismet: init
Date: Wed, 14 Jan 2026 17:54:57 +0000
Message-ID: <474874.c3750874389@nixpkgs.nixlore.dev>
In-Reply-To: <474874@nixpkgs.nixlore.dev>
References: <474874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474874#issuecomment-3750874389
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why make `peertubePlugins` before the nixos module has support for plugins? It seems like it could confuse people.

Good point. Do you think the [module's plugin support](https://github.com/ngi-nix/ngipkgs/blob/4e4cf896b2758507800f69693a2a4349921096b1/projects/PeerTube/services/peertube/module.nix) is in a good state to be included in Nixpkgs?
