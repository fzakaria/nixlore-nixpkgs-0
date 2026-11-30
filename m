From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quill-log: 13.1.0 -> 14.0.0
Date: Mon, 30 Nov 2026 02:34:58 +0000
Message-ID: <595334.patch.5609513295b0@nixpkgs.nixlore.dev>
In-Reply-To: <595334@nixpkgs.nixlore.dev>
References: <595334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595334/commits/5609513295b06b335cbf99f087c28c38b4674c1f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quill-log/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qu/quill-log/package.nix b/pkgs/by-name/qu/quill-log/package.nix
index a287a03bfe0a..0af530d91b54 100644
--- a/pkgs/by-name/qu/quill-log/package.nix
+++ b/pkgs/by-name/qu/quill-log/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "quill-log";
-  version = "13.1.0";
+  version = "14.0.0";
 
   src = fetchFromGitHub {
     owner = "odygrd";
     repo = "quill";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZeZGATTs/pYZiV/d9gN56fzCt+DPPI1ZUh3u05+5C1s=";
+    hash = "sha256-PGEjbONnAckZb6tg+CylLTMJhdrxEce48UgRZ6Ntr2I=";
   };
 
   nativeBuildInputs = [ cmake ];
