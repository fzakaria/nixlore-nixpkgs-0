From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] [25.05] phpExtensions.blackfire: 1.92.32 -> 1.92.40; add aarch64-darwin
Date: Tue, 22 Jul 2025 08:12:36 +0000
Message-ID: <427382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427382
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of #421482, for which I require #409816, #413086, #416068, #421366. Added #424250 for good measure.

I can't find a changelog for this, but given that it's only patch version bumps, I'll assume this is OK.

My goal is to fix this assertion error: `error: blackfire does not support PHP version 8.4 on aarch64-darwin.`, because it blocks doing #426629 on release-25.05.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/427382
base-commit: 350a3f601cf66a87ae1cbcd05ff971807cffe1ef
