From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] llmfit: set __darwinAllowLocalNetworking
Date: Fri, 25 Sep 2026 22:18:08 +0000
Message-ID: <566987.patch.5e489f6a53fc@nixpkgs.nixlore.dev>
In-Reply-To: <566987@nixpkgs.nixlore.dev>
References: <566987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566987/commits/5e489f6a53fc2dbe66ac7f49e3726d24739b5422
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ll/llmfit/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ll/llmfit/package.nix b/pkgs/by-name/ll/llmfit/package.nix
index 7afde4ba9bea..411e4ff476b7 100644
--- a/pkgs/by-name/ll/llmfit/package.nix
+++ b/pkgs/by-name/ll/llmfit/package.nix
@@ -33,6 +33,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=text_probe_recovers_when_json_fails"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "TUI to find LLM models right sized for the system's RAM, CPU, and GPU";
     homepage = "https://github.com/AlexsJones/llmfit";
