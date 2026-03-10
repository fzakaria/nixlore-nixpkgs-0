From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] models-dev: 0-unstable-2026-03-01 -> 0-unstable-2026-03-09
Date: Tue, 10 Mar 2026 00:17:18 +0000
Message-ID: <498396.patch.5fec8e7962b4@nixpkgs.nixlore.dev>
In-Reply-To: <498396@nixpkgs.nixlore.dev>
References: <498396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498396/commits/5fec8e7962b49581860e6c5bbe3eab59b2674874
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/models-dev/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/models-dev/package.nix b/pkgs/by-name/mo/models-dev/package.nix
index d48542b57eed..9fd8db5db6a4 100644
--- a/pkgs/by-name/mo/models-dev/package.nix
+++ b/pkgs/by-name/mo/models-dev/package.nix
@@ -9,12 +9,12 @@
 }:
 let
   pname = "models-dev";
-  version = "0-unstable-2026-03-01";
+  version = "0-unstable-2026-03-09";
   src = fetchFromGitHub {
     owner = "anomalyco";
     repo = "models.dev";
-    rev = "fec48b83d3ef80134f2636202bbb81774ecf631a";
-    hash = "sha256-nxUVyGzFwO7slGZr6lSHYqJKtEzYpW+eLxfMtAV28fk=";
+    rev = "a9f79d67946f658af9e92b4ab81aa55b0f862cc4";
+    hash = "sha256-w0Ed092mWKXlMPgaofwn7UxZm9uDP5NzIduSrADVmwc=";
   };
 
   node_modules = stdenvNoCC.mkDerivation {
