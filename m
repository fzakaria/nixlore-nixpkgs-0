From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pffft: 0-unstable-2022-04-10 -> 0-unstable-2025-06-09
Date: Sun, 19 Oct 2025 00:11:01 +0000
Message-ID: <453369.patch.19e6edd36ca3@nixpkgs.nixlore.dev>
In-Reply-To: <453369@nixpkgs.nixlore.dev>
References: <453369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453369/commits/19e6edd36ca38318330a0a35f432146f37e19da6
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pf/pffft/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pf/pffft/package.nix b/pkgs/by-name/pf/pffft/package.nix
index 6631385b9bf2..1679c076425d 100644
--- a/pkgs/by-name/pf/pffft/package.nix
+++ b/pkgs/by-name/pf/pffft/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation {
   pname = "pffft";
-  version = "0-unstable-2022-04-10";
+  version = "0-unstable-2025-06-09";
 
   src = fetchFromGitHub {
     owner = "marton78";
     repo = "pffft";
-    rev = "08f5ed2618ac06d7dcc83d209d7253dc215274d5";
-    sha256 = "sha256-9LfLQ17IRsbEwGQJZzhW2Av4en1KuJVicLrS2AyjUZY=";
+    rev = "9ae907aae7a39c08cea398778b9496ba7484423a";
+    sha256 = "sha256-+efWiBrJzC188tDSPHMARRDArzx/4E8GYPMfDHAND8k=";
   };
 
   nativeBuildInputs = [ cmake ];
