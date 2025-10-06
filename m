From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd: 257.7 -> 257.8 update fails to start `systemd-hostnamed.socket`; breaking hostname resolution over varlink
Date: Mon, 06 Oct 2025 16:33:25 +0000
Message-ID: <449092.c3372698970@nixpkgs.nixlore.dev>
In-Reply-To: <449092@nixpkgs.nixlore.dev>
References: <449092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449092#issuecomment-3372698970
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that `systemd-hostnamed.service` stops itself when idle. so not restarting it at all seems to be the way to go for rolling out updates to it.
