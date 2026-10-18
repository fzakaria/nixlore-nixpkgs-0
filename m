From: "Holiu618" <Holiu618@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] thonny: adopt
Date: Sun, 18 Oct 2026 07:49:01 +0000
Message-ID: <575517.patch.379d4b94b234@nixpkgs.nixlore.dev>
In-Reply-To: <575517@nixpkgs.nixlore.dev>
References: <575517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575517/commits/379d4b94b234080dfcf10930c2bf4df338351682
X-GitHub-Login: Holiu618
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/thonny/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/th/thonny/package.nix b/pkgs/by-name/th/thonny/package.nix
index 8f9a7f6c036e..9206807932ed 100644
--- a/pkgs/by-name/th/thonny/package.nix
+++ b/pkgs/by-name/th/thonny/package.nix
@@ -90,6 +90,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     '';
     homepage = "https://www.thonny.org/";
     license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ Holiu618 ];
     platforms = lib.platforms.unix;
     mainProgram = "thonny";
   };
