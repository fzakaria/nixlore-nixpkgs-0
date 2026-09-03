From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] navidromePlugins: refactor to add buildNavidromeRustPlugin; lyrics-plugin: init at 8.1.0
Date: Thu, 03 Sep 2026 19:38:46 +0000
Message-ID: <541813.c5531125281@nixpkgs.nixlore.dev>
In-Reply-To: <541813@nixpkgs.nixlore.dev>
References: <541813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541813#issuecomment-5531125281
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@skiinganchor looks like my disk filled up. aarch64-linux passes after nix-collect garbage. Additionally I shouldn't have run navidrome.passthru.tests for aarch64-darwin as it just runs the tests in an aarch64-linux vm (which wasn't configured properly on my host).

All good now should be ready for merge.
