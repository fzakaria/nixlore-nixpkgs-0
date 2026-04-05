From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/services: move portable service infrastructure out of nixos/
Date: Sun, 05 Apr 2026 20:19:28 +0000
Message-ID: <506519.c4189468559@nixpkgs.nixlore.dev>
In-Reply-To: <506519@nixpkgs.nixlore.dev>
References: <506519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506519#issuecomment-4189468559
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would also be nice if we have a proper attribute to reference for `portable-lib` instead of a file path we have to manually import, something like `lib.portable` or the `lib` division @roberth was talking about, since this change won't be backwards compatible (mind you this only effects a grand total of ~2 non nixpkgs repositories based on a quick github search, so it's not a huge concern)

opened #507052 now for this.
i'm hoping `lib.services` might help alleviate confusion from the internal 'portable' vs external 'modular' naming, but feedback welcome there...
