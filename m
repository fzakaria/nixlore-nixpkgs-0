From: "Sean Gilligan" <sean@msgilligan.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zulu25: set as default for zulu
Date: Tue, 16 Sep 2025 17:42:15 +0000
Message-ID: <443523.patch.0883f815db0d@nixpkgs.nixlore.dev>
In-Reply-To: <443523@nixpkgs.nixlore.dev>
References: <443523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443523/commits/0883f815db0d5739f51430e164d473131b889e30
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 830b0307bcb4..82e5a4b28fb1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4668,7 +4668,7 @@ with pkgs;
     zulu21
     zulu25
     ;
-  zulu = zulu21;
+  zulu = zulu25;
 
   ### DEVELOPMENT / INTERPRETERS
 
