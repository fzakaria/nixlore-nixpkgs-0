From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kmscon: 9.3.1 -> 9.3.2, nixos/kmscon: run agetty under kmscon
Date: Mon, 16 Feb 2026 16:49:38 +0000
Message-ID: <489469.c3909535708@nixpkgs.nixlore.dev>
In-Reply-To: <489469@nixpkgs.nixlore.dev>
References: <489469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489469#issuecomment-3909535708
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But I launch with `kmscon-launch-gui`, which should take care of passing on the seat, which it does without the changes from this PR.

The only thing `kmscon-launch-gui` does is send signals to `kmscon`, and the systemd service is kept mostly as upstream. I prefer to see this as an upstream issue.
