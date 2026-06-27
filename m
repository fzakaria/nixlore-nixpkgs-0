From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.torch: fix inductor on darwin
Date: Sat, 27 Jun 2026 19:51:18 +0000
Message-ID: <535046.r4576038817@nixpkgs.nixlore.dev>
In-Reply-To: <535046@nixpkgs.nixlore.dev>
References: <535046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535046#pullrequestreview-4576038817
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

### skorch
Darwin now works on `skorch` so remove `badPlatform`

### torchaudio
1. Removed unused input
2. Added suggested testing libraries per `CONTRIBUTING.md`
3. Disabled one test class on Darwin that was causing the build to hang after Pytest completion.
