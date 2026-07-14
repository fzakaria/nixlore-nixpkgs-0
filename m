From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.licenses.stk: use upstream spdx info
Date: Tue, 14 Jul 2026 15:04:35 +0000
Message-ID: <541831.patch.89be98d54031@nixpkgs.nixlore.dev>
In-Reply-To: <541831@nixpkgs.nixlore.dev>
References: <541831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541831/commits/89be98d54031353ecf41ac70d158c685b8a87f26
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses/licenses.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/lib/licenses/licenses.nix b/lib/licenses/licenses.nix
index faaf92e6a68e..324d3a5c7b43 100644
--- a/lib/licenses/licenses.nix
+++ b/lib/licenses/licenses.nix
@@ -1404,9 +1404,8 @@ lib.mapAttrs mkLicense (
     };
 
     stk = {
-      shortName = "stk";
-      fullName = "Synthesis Tool Kit 4.3";
-      url = "https://github.com/thestk/stk/blob/master/LICENSE";
+      spdxId = "MIT-STK";
+      fullName = "MIT-STK License";
     };
 
     sudo = {
