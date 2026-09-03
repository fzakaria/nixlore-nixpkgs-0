From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] doc/rl-2611: mention Firefox appDataDir wrapper argument
Date: Thu, 03 Sep 2026 00:24:35 +0000
Message-ID: <559332.patch.91b3e8680ad0@nixpkgs.nixlore.dev>
In-Reply-To: <559332@nixpkgs.nixlore.dev>
References: <559332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559332/commits/91b3e8680ad09fd1185ac0a6dccac82b6608dbcf
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 704cb65f3b542f23da3a70d5f2017d9fc9120b0b)
---
 doc/release-notes/rl-2611.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index b2ed8a86318b..5ae86e65c7b6 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -28,6 +28,8 @@
 
 - Create the first release note entry in this section!
 
+- Firefox wrapper now accepts an optional `appDataDir` argument, which sets `MOZ_APP_DATA` to relocate Firefox application data. This is especially useful on macOS 27 and later, where wrapped Firefox applications may be denied access to profiles in traditional application data directory.
+
 ## Nixpkgs Library {#sec-nixpkgs-release-26.11-lib}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
