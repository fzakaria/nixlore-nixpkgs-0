From: "Oliver Hagenauer" <oliverhagenauer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fix: added name to maintainers list
Date: Sun, 31 May 2026 14:52:19 +0000
Message-ID: <526380.patch.173adbddd07e@nixpkgs.nixlore.dev>
In-Reply-To: <526380@nixpkgs.nixlore.dev>
References: <526380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526380/commits/173adbddd07ecce4eb147b5823761eec23d574ff
X-GitHub-Login: Mowerick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index a4579aa107b1..ff7f02eda1c0 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -18562,8 +18562,9 @@
   Mowerick = {
     email = "oliverhagenauer@gmail.com";
     github = "Mowerick";
-    keys = [ { fingerprint = "6472 901A F0E7 F983 4893  042F 5F76 361C 2EF9 C95F"; } ];
     githubId = 102822250;
+    keys = [ { fingerprint = "6472 901A F0E7 F983 4893  042F 5F76 361C 2EF9 C95F"; } ];
+    name = "Oliver Hagenauer";
   };
   mpcsh = {
     email = "m@mpc.sh";
