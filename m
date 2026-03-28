From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] labrador: init at 0-unstable-2026-01-05
Date: Sat, 28 Mar 2026 21:57:17 +0000
Message-ID: <477199.c4148887487@nixpkgs.nixlore.dev>
In-Reply-To: <477199@nixpkgs.nixlore.dev>
References: <477199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477199#issuecomment-4148887487
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Addressed @SuperSandro2000's review feedback, rebased, and squashed into a single commit. Changes applied:

- Replaced shell-level binary install with Nix-level `if stdenv.hostPlatform.isDarwin` to prevent silent failure
- Verified all other suggestions were already applied (udev rule as file, platform `throw`, `sharedLibrary` extension, qmake hook, simplified firmware/icon install, maintainer)
