From: "NooNameR" <NooNameR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/qbittorrent: serverConfig never updates when qBittorrent.conf exists.
Date: Mon, 13 Apr 2026 09:03:26 +0000
Message-ID: <503103.c4235162020@nixpkgs.nixlore.dev>
In-Reply-To: <503103@nixpkgs.nixlore.dev>
References: <503103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503103#issuecomment-4235162020
X-GitHub-Login: NooNameR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I figured, I had `PermissionsStartOnly = mkDefault true;`. so this ran preStart as root. I still think preStart is not great idea, could we replace with tmpFiles instead?
