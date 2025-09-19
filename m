From: "Cameo007" <Cameo007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] librepods: 0.1.0-unstable-2025-12-07 -> 0.2.0-alpha.2, nixos/librepods: init
Date: Fri, 19 Sep 2025 19:15:34 +0000
Message-ID: <444137.c3313501053@nixpkgs.nixlore.dev>
In-Reply-To: <444137@nixpkgs.nixlore.dev>
References: <444137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444137#issuecomment-3313501053
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No problem, I really appreciate your patience.

There is just one thing from my side.
One one hand the program needs to be run as root for some bluetooth stuff to work but on the other hand pactl does not work as root. Also I don't think that the user should necessarily need to run this as root.

The nightly version showed some logs about `CAP_NET_ADMIN` being necessary here.
However enabling it on a copy of the binary (the one in `./result` is read-only) with `sudo setcap cap_net_admin+ep librepods` does not help.

Is there a way we can set this in the package or is this something the user has to do?
