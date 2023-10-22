From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: podman fails to connect container to macvlan network after netavark transition
Date: Sun, 22 Oct 2023 14:06:44 +0000
Message-ID: <250263.c1774104800@nixpkgs.nixlore.dev>
In-Reply-To: <250263@nixpkgs.nixlore.dev>
References: <250263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250263#issuecomment-1774104800
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no systemd unit for this socket, at least I can't find it. So there seems to be nothing to `start`
