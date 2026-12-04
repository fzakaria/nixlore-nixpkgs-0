From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] nixos/tests/limesurvey: drop aanderse from maintainers
Date: Fri, 04 Dec 2026 21:39:29 +0000
Message-ID: <597674.patch.59883abd4c15@nixpkgs.nixlore.dev>
In-Reply-To: <597674@nixpkgs.nixlore.dev>
References: <597674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597674/commits/59883abd4c15207e1a8afb839deaea4294ed8c72
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/limesurvey.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/tests/limesurvey.nix b/nixos/tests/limesurvey.nix
index 3e24040c9903..65f2dbd15ed7 100644
--- a/nixos/tests/limesurvey.nix
+++ b/nixos/tests/limesurvey.nix
@@ -2,7 +2,6 @@
 
 {
   name = "limesurvey";
-  meta.maintainers = [ lib.maintainers.aanderse ];
 
   nodes.machine = {
     services.limesurvey = {
