From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wpa_supplicant: harden and run as unprivileged user
Date: Thu, 01 Jan 2026 17:55:28 +0000
Message-ID: <427528.c3703947765@nixpkgs.nixlore.dev>
In-Reply-To: <427528@nixpkgs.nixlore.dev>
References: <427528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427528#issuecomment-3703947765
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [quote="rnhmjoj, post:116, topic:17574"]
**Note for NetworkManager users**: before this changes NetworkManager spawned its own `wpa_supplicant` daemon, but now it uses `networking.wireless`. So, if you have a `networking.wireless.enable = false` in your configuration, you should remove that line.
[/quote]


Ah, that explains it! Thanks
