From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mpdris2: adopt by acidbong
Date: Mon, 08 Jun 2026 16:23:07 +0000
Message-ID: <529592.patch.8960efe83554@nixpkgs.nixlore.dev>
In-Reply-To: <529592@nixpkgs.nixlore.dev>
References: <529592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529592/commits/8960efe83554b8c9daa05c10ddf59612f57311a3
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpdris2/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mp/mpdris2/package.nix b/pkgs/by-name/mp/mpdris2/package.nix
index 8beb193aafb5..bb1f9cca323c 100644
--- a/pkgs/by-name/mp/mpdris2/package.nix
+++ b/pkgs/by-name/mp/mpdris2/package.nix
@@ -60,7 +60,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     description = "MPRIS 2 support for mpd";
     homepage = "https://github.com/eonpatapon/mpDris2/";
     license = lib.licenses.gpl3Plus;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ acidbong ];
     platforms = lib.platforms.unix;
     mainProgram = "mpDris2";
   };
