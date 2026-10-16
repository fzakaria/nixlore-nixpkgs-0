From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-nextest: enable structuredAttrs
Date: Fri, 16 Oct 2026 23:35:29 +0000
Message-ID: <575037.patch.5f1e42b69f0f@nixpkgs.nixlore.dev>
In-Reply-To: <575037@nixpkgs.nixlore.dev>
References: <575037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575037/commits/5f1e42b69f0fe8c44c46523415099542d09a555d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-nextest/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ca/cargo-nextest/package.nix b/pkgs/by-name/ca/cargo-nextest/package.nix
index 87e87ae548e8..6284a7f49998 100644
--- a/pkgs/by-name/ca/cargo-nextest/package.nix
+++ b/pkgs/by-name/ca/cargo-nextest/package.nix
@@ -42,6 +42,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     extraArgs = [ "--version-regex=^cargo-nextest-([0-9.]+)$" ];
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Next-generation test runner for Rust projects";
     mainProgram = "cargo-nextest";
