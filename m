From: "sergioia-dev" <sergioidarraga2110@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] orca-ade: use libxscrnsaver attribute name
Date: Tue, 01 Dec 2026 21:41:30 +0000
Message-ID: <596292.patch.ae8612eba80d@nixpkgs.nixlore.dev>
In-Reply-To: <596292@nixpkgs.nixlore.dev>
References: <596292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596292/commits/ae8612eba80d79adc5cc72239c26fc5f095b149a
X-GitHub-Login: sergioia-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/orca-ade/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/or/orca-ade/package.nix b/pkgs/by-name/or/orca-ade/package.nix
index 91ff6a366a73..681dbf8f1dfe 100644
--- a/pkgs/by-name/or/orca-ade/package.nix
+++ b/pkgs/by-name/or/orca-ade/package.nix
@@ -21,7 +21,7 @@
   libnotify,
   libsecret,
   libxkbcommon,
-  libXScrnSaver,
+  libxscrnsaver,
   libx11,
   libxcb,
   libxcomposite,
@@ -68,7 +68,7 @@ stdenv.mkDerivation rec {
     libnotify
     libsecret
     libxkbcommon
-    libXScrnSaver
+    libxscrnsaver
     libx11
     libxcb
     libxcomposite
