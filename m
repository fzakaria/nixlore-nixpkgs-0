From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] cjdns-tools: enable darwin support
Date: Thu, 17 Jul 2025 18:13:57 +0000
Message-ID: <426168.patch.ac71292aa1de@nixpkgs.nixlore.dev>
In-Reply-To: <426168@nixpkgs.nixlore.dev>
References: <426168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426168/commits/ac71292aa1deb1df1914029f45b1321d647da21a
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cj/cjdns-tools/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cj/cjdns-tools/package.nix b/pkgs/by-name/cj/cjdns-tools/package.nix
index 9e68412928e6..90ab4d61ae82 100644
--- a/pkgs/by-name/cj/cjdns-tools/package.nix
+++ b/pkgs/by-name/cj/cjdns-tools/package.nix
@@ -42,7 +42,7 @@ stdenv.mkDerivation {
     description = "Tools for cjdns managment";
     license = licenses.gpl3Plus;
     maintainers = [ ];
-    platforms = platforms.linux;
+    platforms = platforms.linux ++ platforms.darwin;
     mainProgram = "cjdns-tools";
   };
 }
