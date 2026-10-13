From: "qam1s" <qam1s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] niri-punto: 0.3.10 -> 0.3.11
Date: Tue, 13 Oct 2026 14:35:54 +0000
Message-ID: <573614.patch.7bd280f2be56@nixpkgs.nixlore.dev>
In-Reply-To: <573614@nixpkgs.nixlore.dev>
References: <573614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573614/commits/7bd280f2be56f9bb3075aaeefaa692b1630b9c1c
X-GitHub-Login: qam1s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/niri-punto/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/niri-punto/package.nix b/pkgs/by-name/ni/niri-punto/package.nix
index 919ee343b658..2e36aeec5f49 100644
--- a/pkgs/by-name/ni/niri-punto/package.nix
+++ b/pkgs/by-name/ni/niri-punto/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "niri-punto";
-  version = "0.3.10";
+  version = "0.3.11";
 
   src = fetchFromGitHub {
     owner = "qam1s";
     repo = "niri-punto";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Q4Jtkyh44OM/4PmeLCEq01Y5QDPpvaylygcjukybWNk=";
+    hash = "sha256-h3LxPW8EsHKS4n9Aw5lsWLhyrNvgheas5ZhEbng530Y=";
   };
 
-  cargoHash = "sha256-snbTF9WvFM5v3zrGi3H18QKz0nMZ4vvuMuJ+VhDo8gs=";
+  cargoHash = "sha256-Z4iq3aQ1ywnd2K2yPOQccqUIp+Fx0mtoF/6NHOwk0uc=";
 
   __structuredAttrs = true;
 
