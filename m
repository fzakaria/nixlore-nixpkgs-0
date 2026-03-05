From: "Alexander Bantyev" <balsoft@balsoft.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] teams/security-review: init
Date: Thu, 05 Mar 2026 14:24:51 +0000
Message-ID: <496902.patch.c7c5c0b2cf3e@nixpkgs.nixlore.dev>
In-Reply-To: <496902@nixpkgs.nixlore.dev>
References: <496902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496902/commits/c7c5c0b2cf3ef2a670f635f81f093d6c7691202d
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Security Review team reviews changes to core packages for Nixpkgs
security vulnerabilities.

See also: https://github.com/nixOS/nixpkgs/issues/494349
---
 maintainers/team-list.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index bad67fd029fe..37503bf6abe6 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -719,6 +719,10 @@ with lib.maintainers;
     enableFeatureFreezePing = true;
   };
 
+  security-review = {
+    github = "security-review";
+  };
+
   stdenv = {
     enableFeatureFreezePing = true;
     github = "stdenv";
