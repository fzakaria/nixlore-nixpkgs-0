From: "byteflavour" <byteflavour@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perses: security issues < 0.54.0-rc.0
Date: Tue, 22 Sep 2026 01:33:59 +0000
Message-ID: <564873.c5769982443@nixpkgs.nixlore.dev>
In-Reply-To: <564873@nixpkgs.nixlore.dev>
References: <564873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564873#issuecomment-5769982443
X-GitHub-Login: byteflavour
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Status:

- **master** is not affected: perses has been on 0.54.0 since #552704 (merged 2026-09-05). All three CVEs are fixed upstream in 0.54.0-beta.3 / 0.54.0-rc.0, so 0.54.0 contains the fixes.
- **release-26.05** ships 0.53.1 and is affected. Backport of the 0.54.0 update: #565694 (built on x86_64-linux and aarch64-linux, `nixosTests.perses` passes on x86_64-linux).

There is no newer 0.54.x upstream and 0.55 is beta-only, so 0.54.0 is the minimal fixed version.
