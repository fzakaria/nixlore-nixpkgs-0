From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nextcloud33Packages.apps.memories: init at 8.0.1
Date: Mon, 06 Apr 2026 17:31:23 +0000
Message-ID: <507327.patch.5d7143af1f0b@nixpkgs.nixlore.dev>
In-Reply-To: <507327@nixpkgs.nixlore.dev>
References: <507327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507327/commits/5d7143af1f0b1760fef1230ba5fa1a2e11614773
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nextcloud/packages/apps/memories.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/servers/nextcloud/packages/apps/memories.nix b/pkgs/servers/nextcloud/packages/apps/memories.nix
index 598897e33391..9f2a35716f1d 100644
--- a/pkgs/servers/nextcloud/packages/apps/memories.nix
+++ b/pkgs/servers/nextcloud/packages/apps/memories.nix
@@ -18,6 +18,11 @@ let
       srcHash = "sha256-KyUfrKHnRO3lMin0seSNFRnRRTPo12NbbvbkSpxSMQE=";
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
