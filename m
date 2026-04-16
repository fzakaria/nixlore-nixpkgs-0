From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] erlang_29: 29.0-rc2 -> 29.0-rc3
Date: Thu, 16 Apr 2026 03:38:37 +0000
Message-ID: <510473.patch.ed9a932b9bb1@nixpkgs.nixlore.dev>
In-Reply-To: <510473@nixpkgs.nixlore.dev>
References: <510473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510473/commits/ed9a932b9bb12f8cf6d7804211b2d6ece589ed54
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/erlang/otp/releases/tag/OTP-29.0-rc3
Announcement: https://www.erlang.org/news/186
---
 pkgs/development/interpreters/erlang/29.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/erlang/29.nix b/pkgs/development/interpreters/erlang/29.nix
index 55f235e287ae..51fc071a9ff5 100644
--- a/pkgs/development/interpreters/erlang/29.nix
+++ b/pkgs/development/interpreters/erlang/29.nix
@@ -1,6 +1,6 @@
 genericBuilder:
 
 genericBuilder {
-  version = "29.0-rc2";
-  hash = "sha256-UyXOfDWuA0HSF81+kS7IAignI14Gjuo8yAVGqABQgHg=";
+  version = "29.0-rc3";
+  hash = "sha256-lDuxydEG+BKXXvrTE4uaye5cxjJayRw/SCu+fKggpdM=";
 }
