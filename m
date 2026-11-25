From: "Sachin Sankar" <mail.sachinsankar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] basedpyright: enable strict deps
Date: Wed, 25 Nov 2026 01:11:42 +0000
Message-ID: <592769.patch.1952d7b1eec4@nixpkgs.nixlore.dev>
In-Reply-To: <592769@nixpkgs.nixlore.dev>
References: <592769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592769/commits/1952d7b1eec4bff6011c990be277e98c4878b199
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7340060a28a846ecd2390918bd4494e3f2127ac3)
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
