From: "Jacka10086" <Jacka10086@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wmediumd: init at unstable-2026-07-23
Date: Sun, 06 Sep 2026 04:12:38 +0000
Message-ID: <560400.c5556821543@nixpkgs.nixlore.dev>
In-Reply-To: <560400@nixpkgs.nixlore.dev>
References: <560400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560400#issuecomment-5556821543
X-GitHub-Login: Jacka10086
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @teto @RossSmyth — this is the related `wmediumd` init (wireless medium simulator for Mininet-WiFi), following up on #560109.

Note: this branch is intentionally stacked on #560109 (the package references the `jacka10086` maintainer entry introduced there), so please review/merge #560109 first — afterwards this PR's diff will contain only the `wmediumd` package. CI is green and it builds locally. Happy to make any changes. Thanks!
