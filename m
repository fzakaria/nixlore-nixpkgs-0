From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dvtm-unstable: fix version
Date: Wed, 29 Jul 2026 02:50:27 +0000
Message-ID: <546933.patch.a67ffae9c7aa@nixpkgs.nixlore.dev>
In-Reply-To: <546933@nixpkgs.nixlore.dev>
References: <546933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546933/commits/a67ffae9c7aadf98b7aba10ea65ae81936185c1d
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/dvtm/unstable.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/dvtm/unstable.nix b/pkgs/tools/misc/dvtm/unstable.nix
index dbb4d37a49da..61e0508e8ea4 100644
--- a/pkgs/tools/misc/dvtm/unstable.nix
+++ b/pkgs/tools/misc/dvtm/unstable.nix
@@ -9,7 +9,7 @@ let
 in
 callPackage ./dvtm.nix {
   pname = "dvtm-unstable";
-  version = "unstable-2021-03-09";
+  version = "0.15-unstable-2021-03-09";
 
   src = fetchzip {
     urls = [
