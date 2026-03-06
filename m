From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] prek: Add long description
Date: Fri, 06 Mar 2026 07:47:42 +0000
Message-ID: <497124.patch.079cc7b1306b@nixpkgs.nixlore.dev>
In-Reply-To: <497124@nixpkgs.nixlore.dev>
References: <497124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497124/commits/079cc7b1306bc7a2b001e0379524129dc55befac
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Copied from
<https://github.com/j178/prek/blob/a356523dc01b3e794f894f87ce45a9ddde78b1d0/README.md>.
---
 pkgs/by-name/pr/prek/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/pr/prek/package.nix b/pkgs/by-name/pr/prek/package.nix
index 38281780af21..c6d60d4f7bc7 100644
--- a/pkgs/by-name/pr/prek/package.nix
+++ b/pkgs/by-name/pr/prek/package.nix
@@ -53,6 +53,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     homepage = "https://github.com/j178/prek";
     description = "Reimagined version of pre-commit, built in Rust";
+    longDescription = ''
+      [pre-commit](https://pre-commit.com/) is a framework to run hooks written
+      in many languages, and it manages the language toolchain and dependencies
+      for running the hooks.
+
+      `prek` is a reimagined version of pre-commit, built in Rust. It is
+      designed to be a faster, dependency-free and drop-in alternative for it,
+      while also providing some additional long-requested features.
+    '';
     mainProgram = "prek";
     changelog = "https://github.com/j178/prek/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = [ lib.licenses.mit ];
