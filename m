From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drupal: 11.3.1 -> 11.3.2
Date: Tue, 13 Jan 2026 21:46:27 +0000
Message-ID: <479788.c3746712185@nixpkgs.nixlore.dev>
In-Reply-To: <479788@nixpkgs.nixlore.dev>
References: <479788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479788#issuecomment-3746712185
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I'm going to close this. After more testing, it looks like the build failure is because of a regression. This pull fixes it. https://github.com/NixOS/nixpkgs/pull/475201. The pull in question also updates the drupal vendor hash, so the one that comes with this PR will almost certainly be wrong.
