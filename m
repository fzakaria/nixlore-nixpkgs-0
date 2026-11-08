From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headroom: init at 0.42.0
Date: Sun, 08 Nov 2026 22:49:30 +0000
Message-ID: <569784.c6728245662@nixpkgs.nixlore.dev>
In-Reply-To: <569784@nixpkgs.nixlore.dev>
References: <569784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569784#issuecomment-6728245662
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `0.42.0` builds cleanly against current `master`
- `0.43.1` needs an update to `python3Packages.opentelemetry-api`: https://github.com/NixOS/nixpkgs/pull/585167

I'll squash `0.42.0` into this PR, then handle the OTEL API separately; it might have some trickle-down effect depending on whether I also need to update the exporters / instrumentation wrappers / distro package.
