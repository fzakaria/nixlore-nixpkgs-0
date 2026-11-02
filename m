From: "novalkun" <novalkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/nordvpn: add meshnet support
Date: Mon, 02 Nov 2026 22:13:55 +0000
Message-ID: <576413.r5744148550@nixpkgs.nixlore.dev>
In-Reply-To: <576413@nixpkgs.nixlore.dev>
References: <576413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576413#pullrequestreview-5744148550
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Now that #582148 bumped nordvpn to 6.0.2, its `lib-versions.env` expects libtelio 6.2.5 (libdrop stays at 9.0.0), so this needs a rebase and a libtelio bump. 6.2.5 changes `Cargo.lock` and `telio-proto`, so `cargoHash` needs updating and it's worth checking `llt-proto-rev.patch` still applies.
