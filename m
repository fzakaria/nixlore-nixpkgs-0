From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.whitenoise: 6.9.0 -> 6.11.0
Date: Sun, 21 Sep 2025 23:11:45 +0000
Message-ID: <444966.r3250198661@nixpkgs.nixlore.dev>
In-Reply-To: <444966@nixpkgs.nixlore.dev>
References: <444966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444966#pullrequestreview-3250198661
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The `disabledTestPaths` attribute should be able to be removed completely? At least, it builds without it on x86_64-linux, and (with the sandbox) {x86-64,aarch64}-darwin.

The `disabledTests` attribute needs to stay, though. Still fails.
