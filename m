From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Botan: Case-Insensitive CN Values Bypass DNS excludedSubtrees Name Constraints (RFC 5280 Violation)
Date: Tue, 08 Sep 2026 22:51:19 +0000
Message-ID: <505318.c5592965782@nixpkgs.nixlore.dev>
In-Reply-To: <505318@nixpkgs.nixlore.dev>
References: <505318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505318#issuecomment-5592965782
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is fixed in `botan3` 3.11.0 and the latest bumps are to 3.13.0 by 16902dbdeaec on master and 3.12.0 by 4b31278cdc98 on release-26.05, both in the channels now, so closing this (also this was filed against nixos-25.11 which is EOL now). reopen if i've missed something
