From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protoc-gen-go: enable structuredAttrs
Date: Wed, 04 Nov 2026 16:35:52 +0000
Message-ID: <583226.patch.813acd8996ec@nixpkgs.nixlore.dev>
In-Reply-To: <583226@nixpkgs.nixlore.dev>
References: <583226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583226/commits/813acd8996ecb07f5ffefe4127a277444b52b005
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/protoc-gen-go/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pr/protoc-gen-go/package.nix b/pkgs/by-name/pr/protoc-gen-go/package.nix
index aad0e7694f23..21248c5c850a 100644
--- a/pkgs/by-name/pr/protoc-gen-go/package.nix
+++ b/pkgs/by-name/pr/protoc-gen-go/package.nix
@@ -8,6 +8,8 @@ buildGoModule (finalAttrs: {
   pname = "protoc-gen-go";
   version = "1.36.12";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "protocolbuffers";
     repo = "protobuf-go";
