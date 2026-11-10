From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opcr-policy: 0.4.0 -> 0.4.4
Date: Tue, 10 Nov 2026 18:30:00 +0000
Message-ID: <586318.patch.faab660f2e19@nixpkgs.nixlore.dev>
In-Reply-To: <586318@nixpkgs.nixlore.dev>
References: <586318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586318/commits/faab660f2e19ad73374f28c86da816d6788ffea9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opcr-policy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opcr-policy/package.nix b/pkgs/by-name/op/opcr-policy/package.nix
index c456cce2a73e..37958f72de44 100644
--- a/pkgs/by-name/op/opcr-policy/package.nix
+++ b/pkgs/by-name/op/opcr-policy/package.nix
@@ -6,15 +6,15 @@
 
 buildGoModule (finalAttrs: {
   pname = "opcr-policy";
-  version = "0.4.0";
+  version = "0.4.4";
 
   src = fetchFromGitHub {
     owner = "opcr-io";
     repo = "policy";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-I086Dj8N+L95beQ5oIXcTwd8ZnD8pvA+dL9576a+wAQ=";
+    sha256 = "sha256-t1aTFDUdN30murpQ2QNHtEGow21SyioadSYgzmY2WDc=";
   };
-  vendorHash = "sha256-S0lTfc09KW8psuZb0flxBMwHsvzsR1XSyObA8jACD+w=";
+  vendorHash = "sha256-d6y3R/oJUfAIZLXanUb0glBsYBLlbSXPvAy1LawW9OM=";
 
   ldflags = [
     "-s"
