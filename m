From: "michaelvanstraten" <michaelvanstraten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qBittorrent: add configFile option
Date: Fri, 24 Jul 2026 12:25:23 +0000
Message-ID: <545150.c5069820621@nixpkgs.nixlore.dev>
In-Reply-To: <545150@nixpkgs.nixlore.dev>
References: <545150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545150#issuecomment-5069820621
X-GitHub-Login: michaelvanstraten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In other words, is your desired behavior already possible with the current qbittorrent module?

Yes, it is, and I considered it. But this is way less hacky. Exposing a raw configFile option in nixpkgs is also pretty common ([ref](https://search.nixos.org/options?channel=unstable&query=configFile&type=options#show=option%253Aservices.atalkd.configFile)).
