From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] nextcloud33Packages.apps.memories: init at 8.0.1
Date: Wed, 27 Aug 2025 08:49:40 +0000
Message-ID: <437452.patch.5184f249ab8e@nixpkgs.nixlore.dev>
In-Reply-To: <437452@nixpkgs.nixlore.dev>
References: <437452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437452/commits/5184f249ab8e810388fb828730f019c8986649a3
X-GitHub-Login: darkprof83
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5d7143af1f0b1760fef1230ba5fa1a2e11614773)
---
 pkgs/servers/nextcloud/packages/apps/memories.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/servers/nextcloud/packages/apps/memories.nix b/pkgs/servers/nextcloud/packages/apps/memories.nix
index 5c3a8e811a91..61226bd7b425 100644
--- a/pkgs/servers/nextcloud/packages/apps/memories.nix
+++ b/pkgs/servers/nextcloud/packages/apps/memories.nix
@@ -18,6 +18,11 @@ let
       srcHash = "sha256-hiYAQshi84oOw1qfNECWAssbln8UPwD+8Hfb2pKw8no=";
     };
     "32" = latestVersionForNc."31";
+    "33" = {
+      version = "8.0.1";
+      appHash = "sha256-B+O78qjBQbmMnFAvH/5a+YBive+rkBG9AKTX7G3qNR0=";
+      srcHash = "sha256-t/DiGJzSey9YpV5GkepKSGjr5gXc9KWDBtSY5UPRlEU=";
+    };
   };
   currentVersionInfo =
     latestVersionForNc.${ncVersion}
