From: "Stuart Mumford" <stuart@cadair.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] orca-slicer: enable EGL for wxwidgets
Date: Sun, 28 Jun 2026 14:05:08 +0000
Message-ID: <536314.patch.9007b5bf53fb@nixpkgs.nixlore.dev>
In-Reply-To: <536314@nixpkgs.nixlore.dev>
References: <536314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536314/commits/9007b5bf53fb9b6e1ea5a542ff53d10d1cbf47a5
X-GitHub-Login: Cadair
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/orca-slicer/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/or/orca-slicer/package.nix b/pkgs/by-name/or/orca-slicer/package.nix
index 85d0c618d72e..1c26d773c20e 100644
--- a/pkgs/by-name/or/orca-slicer/package.nix
+++ b/pkgs/by-name/or/orca-slicer/package.nix
@@ -47,7 +47,7 @@ let
     (wxwidgets_3_3.override {
       withPrivateFonts = true;
       withWebKit = true;
-      withEGL = false;
+      withEGL = true;
     }).overrideAttrs
       (old: {
         buildInputs = old.buildInputs ++ [ libsecret ];
