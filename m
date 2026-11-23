From: "tophcodes" <tophcodes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] herdr-core: 0.1.20 -> 0.1.22, herdr-desktop: 0.1.15 -> 0.1.16
Date: Mon, 23 Nov 2026 11:12:24 +0000
Message-ID: <592043.c7099230463@nixpkgs.nixlore.dev>
In-Reply-To: <592043@nixpkgs.nixlore.dev>
References: <592043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592043#issuecomment-7099230463
X-GitHub-Login: tophcodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

herdr-app 0.1.17 is out as well, so herdr-desktop could go straight to it. In 0.1.17 another new test in `src/programs.rs` hardcodes `/var/tmp` the same way and needs the same `substituteInPlace` as `src/window.rs`.

herdrdev/herdr-app#1360 already takes care of that upstream. I'm hoping the `AGENTS.md` instruction prevents more of those 🫠.
