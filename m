From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.ultralytics: 8.4.9 -> 8.4.13
Date: Mon, 09 Feb 2026 13:30:20 +0000
Message-ID: <488684.r3773299448@nixpkgs.nixlore.dev>
In-Reply-To: <488684@nixpkgs.nixlore.dev>
References: <488684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488684#pullrequestreview-3773299448
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, could you do that in a separate **prior** commit as it has nothing to do with this update? (It is currently failing on `master`.

- `python3Packages.ultralytics: add mana-byte to maintainers`
- `python3Packages.ultralytics: disable on x86_64-darwin`
- `python3Packages.ultralytics: 8.4.9 -> 8.4.13`
