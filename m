From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {tor,mullvad}-browser: 15.0.19 -> 15.0.20
Date: Fri, 21 Aug 2026 10:50:29 +0000
Message-ID: <553887.c5368893943@nixpkgs.nixlore.dev>
In-Reply-To: <553887@nixpkgs.nixlore.dev>
References: <553887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553887#issuecomment-5368893943
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 553887` run on `x86_64-linux`:

- 2 packages built: `mullvad-browser`, `tor-browser`

Manually tested both binaries with a temporary profile:

- `tor-browser`: reports `Tor Project Firefox 140.14.0esr`; started with `--profile <tmp> --new-instance`, bootstrapped the Tor connection to 100%, and confirmed via `check.torproject.org/api/ip` (`IsTor: true`) plus a successful page load through its SOCKS proxy that browsing works.
- `mullvad-browser`: reports `Mullvad MullvadBrowser 140.14.0esr`; started with `--profile <tmp> --new-instance`, established HTTPS connections and loaded a test page successfully.

LGTM :+1:
