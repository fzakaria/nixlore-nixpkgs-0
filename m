From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: update component packages
Date: Thu, 28 Aug 2025 06:14:38 +0000
Message-ID: <437800.patch.85a468a1e894@nixpkgs.nixlore.dev>
In-Reply-To: <437800@nixpkgs.nixlore.dev>
References: <437800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437800/commits/85a468a1e894658f5ba0844f898abc515a92af74
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 693c0572297b..b6faaaf9ac74 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -6512,7 +6512,8 @@
       ];
     "watson_iot" =
       ps: with ps; [
-      ]; # missing inputs: ibmiotf
+        ibmiotf
+      ];
     "watttime" =
       ps: with ps; [
         aiowatttime
