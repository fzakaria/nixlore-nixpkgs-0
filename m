From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] palp: fix license
Date: Sat, 28 Nov 2026 21:23:31 +0000
Message-ID: <594727.patch.84c1ecb1f3c5@nixpkgs.nixlore.dev>
In-Reply-To: <594727@nixpkgs.nixlore.dev>
References: <594727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594727/commits/84c1ecb1f3c500a4759f236bc6cf4f6424e8225e
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/palp/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/pa/palp/package.nix b/pkgs/by-name/pa/palp/package.nix
index c0ceb1ea5735..3e80edf75c7c 100644
--- a/pkgs/by-name/pa/palp/package.nix
+++ b/pkgs/by-name/pa/palp/package.nix
@@ -85,10 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
     # Not really a changelog, but a one-line summary of each update that should
     # be reviewed on update.
     changelog = "https://hep.itp.tuwien.ac.at/~kreuzer/CY/CYpalp.html";
-    # Just a link on the website pointing to gpl -- now gplv3. When the last
-    # version was released that pointed to gplv2 however, so thats probably
-    # the right license.
-    license = lib.licenses.gpl2;
+    license = lib.licenses.gpl3Only;
     teams = [ lib.teams.sage ];
     platforms = lib.platforms.unix;
   };
