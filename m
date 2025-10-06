From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: DNS over TLS broken in 257.8
Date: Mon, 06 Oct 2025 18:49:18 +0000
Message-ID: <440073.c3373367730@nixpkgs.nixlore.dev>
In-Reply-To: <440073@nixpkgs.nixlore.dev>
References: <440073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440073#issuecomment-3373367730
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd expect unstable to be up to date with stable?

No. unstable is unstable. so it might have build failures .

https://nixpkgs-tracker.ocfox.me/?pr=440130

seems it landed in `nixos-unstable-small`   so you can use that channel instead if you want 257.9 already

https://status.nixos.org seems the main `nixpkgs-unstable` channel is blocked on a build failure
