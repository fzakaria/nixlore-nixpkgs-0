From: =?utf-8?q?Christopher_M=C3=BChl?= <toki@toph.so>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.licenses.commons-clause: mark as redistributable
Date: Mon, 04 May 2026 09:52:55 +0000
Message-ID: <516411.patch.831fdbaa1ff1@nixpkgs.nixlore.dev>
In-Reply-To: <516411@nixpkgs.nixlore.dev>
References: <516411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516411/commits/831fdbaa1ff105b41b4f6eebea5222ea1391d93b
X-GitHub-Login: tophcodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commons Clause restricts selling but not redistribution, so
redistributable = true is correct and allows Hydra to build
packages licensed under it.
---
 lib/licenses/licenses.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/lib/licenses/licenses.nix b/lib/licenses/licenses.nix
index 12301021e9c8..31454256c741 100644
--- a/lib/licenses/licenses.nix
+++ b/lib/licenses/licenses.nix
@@ -490,6 +490,7 @@ lib.mapAttrs mkLicense (
       fullName = "Commons Clause License";
       url = "https://commonsclause.com/";
       free = false;
+      redistributable = true;
     };
 
     cpl10 = {
