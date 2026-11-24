From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] README: restore contributor badge
Date: Tue, 24 Nov 2026 05:41:30 +0000
Message-ID: <592429.patch.b2594433e094@nixpkgs.nixlore.dev>
In-Reply-To: <592429@nixpkgs.nixlore.dev>
References: <592429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592429/commits/b2594433e094d74677d86bb7af242a1c127e20cc
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Limitations: 14K -> 11028
- we used to count anonymous count (people without github accounts)
- display will be exact count the github sidebar reports, not possible
to format it without overengineering it

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 README.md | 1 +
 1 file changed, 1 insertion(+)

diff --git a/README.md b/README.md
index 4177ab3630c5..8d92e64408fc 100644
--- a/README.md
+++ b/README.md
@@ -9,6 +9,7 @@
 </p>
 
 <p align="center">
+  <a href="CONTRIBUTING.md"><img src="https://img.shields.io/badge/dynamic/json?url=https%3A%2F%2Fgithub.com%2FNixOS%2Fnixpkgs%2F_sidebar&query=%24.contributors.contributorCount&label=contributors&color=brightgreen" alt="Contributors badge" /></a>
   <a href="https://opencollective.com/nixos"><img src="https://opencollective.com/nixos/tiers/supporter/badge.svg?label=supporters&color=brightgreen" alt="Open Collective supporters" /></a>
 </p>
 
