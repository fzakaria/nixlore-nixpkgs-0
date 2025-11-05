From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] discourse: 3.5.1 -> 3.5.2
Date: Wed, 05 Nov 2025 07:35:38 +0000
Message-ID: <458750.patch.242292757706@nixpkgs.nixlore.dev>
In-Reply-To: <458750@nixpkgs.nixlore.dev>
References: <458750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458750/commits/242292757706cceb1f1b286d32e6af97e606f6ac
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://meta.discourse.org/t/3-5-2-security-and-maintenance-release/386388
(cherry picked from commit b5d03c91faa799edb3f3741173a22ca10077bbac)
---
 pkgs/servers/web-apps/discourse/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/web-apps/discourse/default.nix b/pkgs/servers/web-apps/discourse/default.nix
index 66ca62d2f8ee..bddb976b3de9 100644
--- a/pkgs/servers/web-apps/discourse/default.nix
+++ b/pkgs/servers/web-apps/discourse/default.nix
@@ -51,13 +51,13 @@
 }@args:
 
 let
-  version = "3.5.1";
+  version = "3.5.2";
 
   src = fetchFromGitHub {
     owner = "discourse";
     repo = "discourse";
     rev = "v${version}";
-    sha256 = "sha256-hMC2YZUxe/zoL2oSMVlWqqiP+UDcJMPVsGzHdh8nwjc=";
+    sha256 = "sha256-8Uzb0cjC3PUrh6Nlu6OJ09GKD+8KZq/IUba2NXLm1JI=";
   };
 
   ruby = ruby_3_3;
