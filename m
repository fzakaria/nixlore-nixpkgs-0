From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wanderer: init at 0.21.0, nixos/wanderer: init
Date: Tue, 23 Sep 2025 08:26:53 +0000
Message-ID: <445238.c3322929188@nixpkgs.nixlore.dev>
In-Reply-To: <445238@nixpkgs.nixlore.dev>
References: <445238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445238#issuecomment-3322929188
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ToDo becfore this can be marked as ready for review:
- [x] change `address` to `origin`, `localhost` by default: `wanderer` exhibits some very strange behavior, not accepting `0.0.0.0` here.
- [x] ~~add `nginx.enable` option to work around this; encourage its use rather than changing `origin`~~
- [x] maybe someone has a smart idea on how to link a custom README? a custom file needs to be placed in `/var/lib/wanderer/web/build/client/md/about.md`, which is a store path.
