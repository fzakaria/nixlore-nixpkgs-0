From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/steam: cursor theme is not passed through to steam
Date: Mon, 08 Dec 2025 22:56:16 +0000
Message-ID: <437281.c3629367293@nixpkgs.nixlore.dev>
In-Reply-To: <437281@nixpkgs.nixlore.dev>
References: <437281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437281#issuecomment-3629367293
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An update to this, it is a broader issue than just Steam, but not quite as broad as I thought. It is FHS wrapped things, but seemingly only ones running through XWayland. For a straightforward example `jetbrains.rider` has the issue, but `jetbrains.rider.override {forceWayland = true;}` does not.
