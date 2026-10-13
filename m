From: "qam1s" <qam1s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] niri-punto: 0.3.9 -> 0.3.10
Date: Tue, 13 Oct 2026 14:35:53 +0000
Message-ID: <573614.patch.f477e3af795b@nixpkgs.nixlore.dev>
In-Reply-To: <573614@nixpkgs.nixlore.dev>
References: <573614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573614/commits/f477e3af795bd8cfd91159ec9e38ae5e05492bde
X-GitHub-Login: qam1s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/niri-punto/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/niri-punto/package.nix b/pkgs/by-name/ni/niri-punto/package.nix
index 922cf02c8935..919ee343b658 100644
--- a/pkgs/by-name/ni/niri-punto/package.nix
+++ b/pkgs/by-name/ni/niri-punto/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "niri-punto";
-  version = "0.3.9";
+  version = "0.3.10";
 
   src = fetchFromGitHub {
     owner = "qam1s";
     repo = "niri-punto";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-twPWIjaM/NfkaLzucUWe/gQ+hzpW53MPtGs7+7Vtz0k=";
+    hash = "sha256-Q4Jtkyh44OM/4PmeLCEq01Y5QDPpvaylygcjukybWNk=";
   };
 
-  cargoHash = "sha256-Wqnv0fgMcixsKVuZlnHnwAN0lFD8FCaqgFndNW8RERQ=";
+  cargoHash = "sha256-snbTF9WvFM5v3zrGi3H18QKz0nMZ4vvuMuJ+VhDo8gs=";
 
   __structuredAttrs = true;
 
