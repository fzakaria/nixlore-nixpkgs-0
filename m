From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] urlencode: Enable structured attributes and strict dependencies
Date: Sat, 24 Oct 2026 19:16:11 +0000
Message-ID: <578448.patch.4792a9b35186@nixpkgs.nixlore.dev>
In-Reply-To: <578448@nixpkgs.nixlore.dev>
References: <578448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578448/commits/4792a9b3518608be6dd673015524f4d5f9203954
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ur/urlencode/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ur/urlencode/package.nix b/pkgs/by-name/ur/urlencode/package.nix
index 1c35efd26544..cd0a5fa4cf51 100644
--- a/pkgs/by-name/ur/urlencode/package.nix
+++ b/pkgs/by-name/ur/urlencode/package.nix
@@ -7,6 +7,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "urlencode";
   version = "1.0.1";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "dead10ck";
     repo = "urlencode";
