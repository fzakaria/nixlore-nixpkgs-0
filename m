From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] remarkable-mouse: unstable-2024-02-23 -> 7.2.0
Date: Mon, 13 Apr 2026 02:08:39 +0000
Message-ID: <509437.patch.ae9bbe33326b@nixpkgs.nixlore.dev>
In-Reply-To: <509437@nixpkgs.nixlore.dev>
References: <509437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509437/commits/ae9bbe33326bdc6c801087602d8d295ed2c2afc9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/remarkable/remarkable-mouse/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/remarkable/remarkable-mouse/default.nix b/pkgs/applications/misc/remarkable/remarkable-mouse/default.nix
index c77cb1ca44f5..21a34d18a128 100644
--- a/pkgs/applications/misc/remarkable/remarkable-mouse/default.nix
+++ b/pkgs/applications/misc/remarkable/remarkable-mouse/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonApplication {
   pname = "remarkable-mouse";
-  version = "unstable-2024-02-23";
+  version = "7.2.0";
 
   src = fetchFromGitHub {
     owner = "Evidlo";
