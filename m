From: "shutdaun" <rostics@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] tcprelay: restrict to Linux, add changelog, update description
Date: Wed, 06 May 2026 19:36:43 +0000
Message-ID: <517418.patch.fc1ab17ef78a@nixpkgs.nixlore.dev>
In-Reply-To: <517418@nixpkgs.nixlore.dev>
References: <517418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517418/commits/fc1ab17ef78a90286dbc28a02d2b0ae2db9d4822
X-GitHub-Login: shutdaun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tc/tcprelay/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tc/tcprelay/package.nix b/pkgs/by-name/tc/tcprelay/package.nix
index 0303c7b11eb9..66e9d4ab7a9a 100644
--- a/pkgs/by-name/tc/tcprelay/package.nix
+++ b/pkgs/by-name/tc/tcprelay/package.nix
@@ -19,12 +19,12 @@ buildGoModule (finalAttrs: {
   __structuredAttrs = true;
 
   meta = with lib; {
-    description = "TCP relay written in Go";
+    description = "TCP traffic relay written in Go";
     homepage = "https://gitlab.com/overhead/tcp-relay";
-    changelog = "";
+    changelog = "https://gitlab.com/overhead/tcp-relay/-/blob/main/CHANGELOG.md";
     license = licenses.mit;
     maintainers = with maintainers; [ shutdaun ];
     mainProgram = "tcprelay";
-    platforms = platforms.all;
+    platforms = platforms.linux;
   };
 })
