From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] augustus-go: enable darwin support
Date: Sun, 25 Oct 2026 00:06:19 +0000
Message-ID: <578572.patch.760f5a2659db@nixpkgs.nixlore.dev>
In-Reply-To: <578572@nixpkgs.nixlore.dev>
References: <578572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578572/commits/760f5a2659db4e6eab0de7db7b67498a05113d20
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/augustus-go/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/au/augustus-go/package.nix b/pkgs/by-name/au/augustus-go/package.nix
index 197c5c6c5031..f1f7a5607e14 100644
--- a/pkgs/by-name/au/augustus-go/package.nix
+++ b/pkgs/by-name/au/augustus-go/package.nix
@@ -29,6 +29,8 @@ buildGoModule (finalAttrs: {
     rm  internal/generators/bedrock/bedrock_test.go
   '';
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "LLM security testing framework for detecting prompt injection, jailbreaks and adversarial attacks";
     homepage = "https://github.com/praetorian-inc/augustus";
