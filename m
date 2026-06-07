From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] http-server: add miniharinn as maintainer
Date: Sun, 07 Jun 2026 13:25:04 +0000
Message-ID: <529131.patch.d931f1f4e542@nixpkgs.nixlore.dev>
In-Reply-To: <529131@nixpkgs.nixlore.dev>
References: <529131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529131/commits/d931f1f4e5421830c44d9b99977c83a76614854e
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/http-server/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ht/http-server/package.nix b/pkgs/by-name/ht/http-server/package.nix
index 015a50bcbd62..92e3bcb277cc 100644
--- a/pkgs/by-name/ht/http-server/package.nix
+++ b/pkgs/by-name/ht/http-server/package.nix
@@ -34,6 +34,6 @@ buildNpmPackage rec {
     homepage = "https://github.com/http-party/http-server";
     license = lib.licenses.mit;
     mainProgram = "http-server";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ miniharinn ];
   };
 }
