From: "KorkutKardes7" <korkutkardes7@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wire-desktop: mac 3.40.5442 -> 3.42.5489
Date: Mon, 13 Jul 2026 13:13:27 +0000
Message-ID: <541443.patch.801b3eb24a40@nixpkgs.nixlore.dev>
In-Reply-To: <541443@nixpkgs.nixlore.dev>
References: <541443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541443/commits/801b3eb24a40c514c62660ca72535fb266dde3fd
X-GitHub-Login: KorkutKardes7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wire-desktop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wi/wire-desktop/package.nix b/pkgs/by-name/wi/wire-desktop/package.nix
index 822107c0d8df..b6663db4acbf 100644
--- a/pkgs/by-name/wi/wire-desktop/package.nix
+++ b/pkgs/by-name/wi/wire-desktop/package.nix
@@ -28,12 +28,12 @@ let
       };
     };
     x86_64-darwin = rec {
-      version = "3.40.5442";
+      version = "3.42.5489";
       src = fetchFromGitHub {
         owner = "wireapp";
         repo = "wire-desktop";
         tag = "macos/${version}";
-        hash = "sha256-pNu+/JKvaKSqHxNeDL8RcDy+FiY3aynQH06t05qgXrA=";
+        hash = "sha256-v80sdksor6V0OVXlBTeMf9Jz8lhQy+UdyTxxupuafeo=";
       };
     };
     aarch64-linux = x86_64-linux;
