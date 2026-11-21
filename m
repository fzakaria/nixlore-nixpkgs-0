From: "Sachin Sankar" <mail.sachinsankar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] basedpyright: enable strict deps
Date: Sat, 21 Nov 2026 20:40:52 +0000
Message-ID: <591458.patch.7340060a28a8@nixpkgs.nixlore.dev>
In-Reply-To: <591458@nixpkgs.nixlore.dev>
References: <591458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591458/commits/7340060a28a846ecd2390918bd4494e3f2127ac3
X-GitHub-Login: sachin-sankar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/basedpyright/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ba/basedpyright/package.nix b/pkgs/by-name/ba/basedpyright/package.nix
index 5911a20a171b..67450e5e73f9 100644
--- a/pkgs/by-name/ba/basedpyright/package.nix
+++ b/pkgs/by-name/ba/basedpyright/package.nix
@@ -50,6 +50,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-/81bd9hAeNQweWk8UOTDZHewbCT55Sa2GbYGYYvMR5c=";
   };
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     nodejs
     pnpm_11
