From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] team/feel-co: init
Date: Mon, 16 Feb 2026 12:35:58 +0000
Message-ID: <491022.patch.ddbffcde25f2@nixpkgs.nixlore.dev>
In-Reply-To: <491022@nixpkgs.nixlore.dev>
References: <491022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491022/commits/ddbffcde25f283aee02c83ee774599b8b06669f4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 93d8755df38e255401c91050e04fe46d183c913d)
---
 maintainers/team-list.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 290bf07f5dd3..c79a55689cce 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -343,6 +343,10 @@ with lib.maintainers;
     enableFeatureFreezePing = true;
   };
 
+  feel-co = {
+    github = "feel-co";
+  };
+
   flutter = {
     enableFeatureFreezePing = false;
     github = "flutter";
