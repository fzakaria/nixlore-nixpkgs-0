From: "arturaz" <arturaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: moonlight-qt: stale QML disk cache after update makes 6.2.0 hang at "Starting Desktop" (qrc:/ QML isn't covered by dont-cache-nix-store-paths.patch)
Date: Sun, 08 Nov 2026 21:05:08 +0000
Message-ID: <585085.c6727107771@nixpkgs.nixlore.dev>
In-Reply-To: <585085@nixpkgs.nixlore.dev>
References: <585085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/585085#issuecomment-6727107771
X-GitHub-Login: arturaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AI disclosure (missed in the original report): Claude Code (Claude Opus 5.5) helped track down the cause and wrote this issue. I reviewed it, and the findings were checked on my machine. Proposed fix: #585113
