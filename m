From: "LambdaBytes" <LambdaBytes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sping: init at 1.6.0
Date: Tue, 13 Oct 2026 13:22:21 +0000
Message-ID: <569222.c6146533337@nixpkgs.nixlore.dev>
In-Reply-To: <569222@nixpkgs.nixlore.dev>
References: <569222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569222#issuecomment-6146533337
X-GitHub-Login: LambdaBytes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to 1.6.0, released today. Its `build.rs` now writes the man page and the completions to `$OUT_DIR/assets` unless `SPING_ASSETS_DIR` names an absolute directory, so the recipe sets it in `preBuild`; apart from the version and the hashes, that is the only change to the recipe. I ran the validation in the description again for 1.6.0.

(Drafted with Claude Code (Claude Opus 5.5) and reviewed by me.)
