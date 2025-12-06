From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] team/feel-co: init
Date: Sat, 06 Dec 2025 08:22:15 +0000
Message-ID: <468360.patch.93d8755df38e@nixpkgs.nixlore.dev>
In-Reply-To: <468360@nixpkgs.nixlore.dev>
References: <468360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468360/commits/93d8755df38e255401c91050e04fe46d183c913d
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 1766ae022e3a..bc3b435fc969 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -342,6 +342,10 @@ with lib.maintainers;
     enableFeatureFreezePing = true;
   };
 
+  feel-co = {
+    github = "feel-co";
+  };
+
   flutter = {
     enableFeatureFreezePing = false;
     github = "flutter";
