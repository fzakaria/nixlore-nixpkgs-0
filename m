From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pnpm_10: 10.29.2 -> 10.30.3
Date: Mon, 09 Mar 2026 10:48:09 +0000
Message-ID: <497702.r3914523119@nixpkgs.nixlore.dev>
In-Reply-To: <497702@nixpkgs.nixlore.dev>
References: <497702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497702#pullrequestreview-3914523119
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are a few packages missing the pin to `pnpm_10_20_2` on `fetchPnpmDeps`. Was this on purpose?

I don't think it should affect anything given the bug is only triggered when building the app, but it might make more sense to have the versions be the same everywhere.

Everything else LGTM, I agree with holding off the update to 10.31.0 until we get an answer upstream.
