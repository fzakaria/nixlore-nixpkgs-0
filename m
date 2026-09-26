From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mmh: fix version; enable strictDeps, structuredAttrs
Date: Sat, 26 Sep 2026 23:13:30 +0000
Message-ID: <567272.patch.ef9988601313@nixpkgs.nixlore.dev>
In-Reply-To: <567272@nixpkgs.nixlore.dev>
References: <567272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567272/commits/ef9988601313b9cdd071de65047b24e611d3003a
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mm/mmh/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mm/mmh/package.nix b/pkgs/by-name/mm/mmh/package.nix
index 1618352e38ab..3c1aa096c0ec 100644
--- a/pkgs/by-name/mm/mmh/package.nix
+++ b/pkgs/by-name/mm/mmh/package.nix
@@ -11,7 +11,10 @@ let
 in
 stdenv.mkDerivation {
   pname = "mmh";
-  version = "unstable-2023-09-24";
+  version = "0.4-unstable-2023-09-24";
+
+  strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchurl {
     url = "http://git.marmaro.de/?p=mmh;a=snapshot;h=${rev};sf=tgz";
