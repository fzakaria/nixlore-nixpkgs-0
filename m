From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] engauge-digitizer: move to live src
Date: Fri, 19 Dec 2025 04:32:24 +0000
Message-ID: <472272.patch.04fac1871959@nixpkgs.nixlore.dev>
In-Reply-To: <472272@nixpkgs.nixlore.dev>
References: <472272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472272/commits/04fac1871959b020e95f384b3ee15b20fc0316ae
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/engauge-digitizer/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/math/engauge-digitizer/default.nix b/pkgs/applications/science/math/engauge-digitizer/default.nix
index 1f7dc5dc3d23..37e501bffe7b 100644
--- a/pkgs/applications/science/math/engauge-digitizer/default.nix
+++ b/pkgs/applications/science/math/engauge-digitizer/default.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
   version = "12.2.2";
 
   src = fetchFromGitHub {
-    owner = "markummitchell";
+    owner = "akhuettel";
     repo = "engauge-digitizer";
     rev = "v${version}";
     sha256 = "sha256-Wj9o3wWbtHsEi6LFH4xDpwVR9BwcWc472jJ/QFDQZvY=";
