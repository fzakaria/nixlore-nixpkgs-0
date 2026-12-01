From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-chrony-exporter: 0.15.0 -> 0.16.0
Date: Tue, 01 Dec 2026 21:32:04 +0000
Message-ID: <596288.patch.76e141e35861@nixpkgs.nixlore.dev>
In-Reply-To: <596288@nixpkgs.nixlore.dev>
References: <596288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596288/commits/76e141e358610c977b94a93d6a795df45cc31c98
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-chrony-exporter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-chrony-exporter/package.nix b/pkgs/by-name/pr/prometheus-chrony-exporter/package.nix
index bc7491b390f2..05e537591afb 100644
--- a/pkgs/by-name/pr/prometheus-chrony-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-chrony-exporter/package.nix
@@ -7,13 +7,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "prometheus-chrony-exporter";
-  version = "0.15.0";
+  version = "0.16.0";
 
   src = fetchFromGitHub {
     owner = "superq";
     repo = "chrony_exporter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yHmizXHSoC3DfIfN6Rd5Adk5RkzERB7E+jSm0yebzZ4=";
+    hash = "sha256-0hM2N3YrTWrWrBfWPSe66eGl0sis+ONcqq4NzNE7D+4=";
     leaveDotGit = true;
     postFetch = ''
       cd "$out"
@@ -36,7 +36,7 @@ buildGoModule (finalAttrs: {
     "-X github.com/prometheus/common/version.BuildUser=nix@nixpkgs"
   ];
 
-  vendorHash = "sha256-Vgsl1CefHlyivJGH2Mo4r3vqVkmmRM1swKZ+nv7RST8=";
+  vendorHash = "sha256-flN1FJsrBqGqjB0dPxiDkUFtKD8B2qmEJcp/OkXfqoE=";
 
   passthru.updateScript = nix-update-script { };
 
