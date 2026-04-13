From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/qbittorrent: serverConfig never updates when qBittorrent.conf exists.
Date: Mon, 13 Apr 2026 09:05:05 +0000
Message-ID: <503103.c4235174515@nixpkgs.nixlore.dev>
In-Reply-To: <503103@nixpkgs.nixlore.dev>
References: <503103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503103#issuecomment-4235174515
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, we can't, because tmpfiles does not support "always copy this in" semantics.
