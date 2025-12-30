From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpredict-unstable: 2.2.1-unstable-2025-09-20 -> 2.5.1-unstable-2026-04-09
Date: Tue, 30 Dec 2025 17:30:25 +0000
Message-ID: <475281.c3700027175@nixpkgs.nixlore.dev>
In-Reply-To: <475281@nixpkgs.nixlore.dev>
References: <475281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475281#issuecomment-3700027175
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's certainly _less_ of a need for `gpredict-unstable` now, but I feel like it probably does make sense to continue to keep it, as it doesn't have a consistent release schedule and I prefer to use unstable variants for packages that don't update frequently, even when they just had a stable release. It's also handy because if anything build-related changes upstream, we'll have a chance to make it happen in `gpredict-unstable` before a stable release (this would have been a very useful thing in at least two packages I maintain).
