From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vale: 3.17.1 -> 3.25.0
Date: Thu, 22 Oct 2026 20:32:51 +0000
Message-ID: <577525.patch.58a0f0c3ae81@nixpkgs.nixlore.dev>
In-Reply-To: <577525@nixpkgs.nixlore.dev>
References: <577525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577525/commits/58a0f0c3ae813dadbdf2373c124851cccd14f86c
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/vale-cli/vale/compare/v3.17.1...v3.25.0

Changelog: https://github.com/vale-cli/vale/releases/tag/v3.25.0
---
 pkgs/by-name/va/vale/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/va/vale/package.nix b/pkgs/by-name/va/vale/package.nix
index 79c665d11ca1..df4f1ca9fccb 100644
--- a/pkgs/by-name/va/vale/package.nix
+++ b/pkgs/by-name/va/vale/package.nix
@@ -11,7 +11,7 @@
 
 buildGoModule rec {
   pname = "vale";
-  version = "3.17.1";
+  version = "3.25.0";
 
   subPackages = [ "cmd/vale" ];
 
@@ -19,10 +19,13 @@ buildGoModule rec {
     owner = "vale-cli";
     repo = "vale";
     tag = "v${version}";
-    hash = "sha256-KSfbqQRv7sLmTHXuyGiG2mUV3g1JByOy3al5wP4JJVg=";
+    hash = "sha256-Ko+7JkwtnHmNdaeAq0LOjJMrUptbvOzDtGHET9xYSvE=";
   };
 
-  vendorHash = "sha256-K7cdb+Qgs6zml+q0PMqsFBK4SDLV2s0Kda8XmV3nZ50=";
+  vendorHash = "sha256-cuSjULIbb7JtP0CkX4eFm9RChi3nQW46k5Ik9DyGYKk=";
+
+  # https://github.com/vale-cli/vale/issues/1153
+  proxyVendor = true;
 
   ldflags = [
     "-s"
