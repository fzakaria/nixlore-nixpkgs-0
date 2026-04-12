From: "NooNameR" <NooNameR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/qbittorrent: serverConfig never updates when qBittorrent.conf exists.
Date: Sun, 12 Apr 2026 20:31:59 +0000
Message-ID: <503103.c4232691043@nixpkgs.nixlore.dev>
In-Reply-To: <503103@nixpkgs.nixlore.dev>
References: <503103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503103#issuecomment-4232691043
X-GitHub-Login: NooNameR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you post the contents of your generated qBittorrent.conf, at least?w

I think I figured, I have `systemd.services.qbittorrent.preStart` (for VPN) in other place, which seems to mess up with pre-start
