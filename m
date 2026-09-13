From: "notklea" <notklea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ofxclient: drop
Date: Sun, 13 Sep 2026 18:42:39 +0000
Message-ID: <436948.r5191782246@nixpkgs.nixlore.dev>
In-Reply-To: <436948@nixpkgs.nixlore.dev>
References: <436948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436948#pullrequestreview-5191782246
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

As you already pointed out, `ledger-autosync` needs to be dropped, since it depends on `ofxclient`, which hasn't received changes since 2025-09-15 (~1y). (the mentioned issue doesn't seem to have been updated either)
