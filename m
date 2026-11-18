From: "Alexander the OK" <34601766+shahzadp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] README: drop the contributors badge
Date: Wed, 18 Nov 2026 19:38:46 +0000
Message-ID: <590043.patch.070ff55b2517@nixpkgs.nixlore.dev>
In-Reply-To: <590043@nixpkgs.nixlore.dev>
References: <590043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590043/commits/070ff55b2517bcebfbf45ff363505a345f8caece
X-GitHub-Login: shahzadp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The img.shields.io/github/contributors-anon/NixOS/nixpkgs badge
paginates the full contributor list and returns HTTP 408 for both
contributors and contributors-anon. The README rendered it broken;
rather than swap in another badge, drop it and keep just the
supporters badge.

Fixes #589589.

Assisted-by: OpenCode (Inkling 2 Small Free)
---
 README.md | 1 -
 1 file changed, 1 deletion(-)

diff --git a/README.md b/README.md
index c232c534ef36..4177ab3630c5 100644
--- a/README.md
+++ b/README.md
@@ -9,7 +9,6 @@
 </p>
 
 <p align="center">
-  <a href="CONTRIBUTING.md"><img src="https://img.shields.io/github/contributors-anon/NixOS/nixpkgs" alt="Contributors badge" /></a>
   <a href="https://opencollective.com/nixos"><img src="https://opencollective.com/nixos/tiers/supporter/badge.svg?label=supporters&color=brightgreen" alt="Open Collective supporters" /></a>
 </p>
 
