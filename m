From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] sqlcheck: add h7x4 to `maintainers`
Date: Tue, 14 Oct 2025 08:23:38 +0000
Message-ID: <451899.patch.fef33f4993db@nixpkgs.nixlore.dev>
In-Reply-To: <451899@nixpkgs.nixlore.dev>
References: <451899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451899/commits/fef33f4993dbffbc1f49aa21c5fe5f16fd698c94
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/sqlcheck/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sq/sqlcheck/package.nix b/pkgs/by-name/sq/sqlcheck/package.nix
index ce91979bc39f..eb392e230012 100644
--- a/pkgs/by-name/sq/sqlcheck/package.nix
+++ b/pkgs/by-name/sq/sqlcheck/package.nix
@@ -46,6 +46,6 @@ stdenv.mkDerivation rec {
     license = licenses.asl20;
     platforms = with platforms; unix ++ windows;
     broken = stdenv.hostPlatform.isDarwin;
-    maintainers = [ ];
+    maintainers = with maintainers; [ h7x4 ];
   };
 }
