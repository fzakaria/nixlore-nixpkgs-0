From: "ljxfstorm" <ljxfstorm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli: 0.1.14 -> 0.1.18
Date: Sun, 10 Aug 2025 04:43:32 +0000
Message-ID: <432020.r3103457793@nixpkgs.nixlore.dev>
In-Reply-To: <432020@nixpkgs.nixlore.dev>
References: <432020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432020#pullrequestreview-3103457793
X-GitHub-Login: ljxfstorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

When updating the version to 0.1.18, we'll need to modify the `installPhase` as well.
Upstream has introduced a new `test-utils` package in 0.1.18, which requires the same installation steps as `cli` and `core`.
