From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: update component packages
Date: Tue, 11 Aug 2026 05:00:14 +0000
Message-ID: <551353.patch.f665767f08c9@nixpkgs.nixlore.dev>
In-Reply-To: <551353@nixpkgs.nixlore.dev>
References: <551353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551353/commits/f665767f08c9b4c1069c502414c621011f170bb7
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index e7011b8d99c0..87cfbbccc486 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -3965,7 +3965,8 @@
       ps: with ps; [
         async-upnp-client
         ifaddr
-      ]; # missing inputs: lyngdorf
+        lyngdorf
+      ];
     "lyric" =
       ps: with ps; [
         aiolyric
@@ -8544,6 +8545,7 @@
     "lupusec"
     "lutron"
     "lutron_caseta"
+    "lyngdorf"
     "lyric"
     "madvr"
     "mailgun"
