From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Various repart image simplifications
Date: Sun, 15 Feb 2026 18:16:01 +0000
Message-ID: <485954.r3805282372@nixpkgs.nixlore.dev>
In-Reply-To: <485954@nixpkgs.nixlore.dev>
References: <485954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485954#pullrequestreview-3805282372
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! Would close https://github.com/NixOS/nixpkgs/issues/463249

> This sets the stage for making repart images compatible with nixos-rebuild build-image

Don't want to be too pedantic, but to avoid confusion: This seems to make `repart-verity-store` images with their use of `system.build.finalImage` compatible with `nixos-rebuild-build-image`.

Plain repart images should have been compatible since https://github.com/NixOS/nixpkgs/pull/401872.
