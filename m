From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/19] nixosTests.mpd: add doronbehar as maintainer
Date: Thu, 30 Oct 2025 13:12:51 +0000
Message-ID: <456989.patch.623427215d58@nixpkgs.nixlore.dev>
In-Reply-To: <456989@nixpkgs.nixlore.dev>
References: <456989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456989/commits/623427215d5828b834c2a1a2fd1acb0507a04b4f
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/mpd.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/mpd.nix b/nixos/tests/mpd.nix
index a6fce888375f..77e2065fca43 100644
--- a/nixos/tests/mpd.nix
+++ b/nixos/tests/mpd.nix
@@ -47,7 +47,10 @@ in
 {
   name = "mpd";
   meta = {
-    maintainers = with lib.maintainers; [ emmanuelrosa ];
+    maintainers = with lib.maintainers; [
+      emmanuelrosa
+      doronbehar
+    ];
   };
 
   nodes = {
