From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pam_ussh: enable structuredAttrs
Date: Sat, 05 Dec 2026 19:58:38 +0000
Message-ID: <598082.patch.6ea9f49219ab@nixpkgs.nixlore.dev>
In-Reply-To: <598082@nixpkgs.nixlore.dev>
References: <598082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598082/commits/6ea9f49219ab20b65abd33cd3edf2dcb9b616f2a
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pam_ussh/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pa/pam_ussh/package.nix b/pkgs/by-name/pa/pam_ussh/package.nix
index 94ac1aff3a5d..dd56766263af 100644
--- a/pkgs/by-name/pa/pam_ussh/package.nix
+++ b/pkgs/by-name/pa/pam_ussh/package.nix
@@ -56,6 +56,8 @@ buildGoModule {
 
   passthru.tests = { inherit (nixosTests) pam-ussh; };
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://github.com/uber/pam-ussh";
     description = "PAM module to authenticate using SSH certificates";
