From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] python3Packages.llama-index-readers-s3: relax llama-index-embeddings-openai
Date: Fri, 27 Nov 2026 00:39:25 +0000
Message-ID: <593924.patch.bde5342185d3@nixpkgs.nixlore.dev>
In-Reply-To: <593924@nixpkgs.nixlore.dev>
References: <593924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593924/commits/bde5342185d33d6a811ba893d1deeb55dd55caa7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/llama-index-readers-s3/default.nix           | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/llama-index-readers-s3/default.nix b/pkgs/development/python-modules/llama-index-readers-s3/default.nix
index f8d2ac32376d..82ed3387ba05 100644
--- a/pkgs/development/python-modules/llama-index-readers-s3/default.nix
+++ b/pkgs/development/python-modules/llama-index-readers-s3/default.nix
@@ -20,6 +20,8 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-9/9mOW4TivdnpCOs4n7U25f2YexKVy0dPQioZ0hgQak=";
   };
 
+  pythonRelaxDeps = [ "llama-index-embeddings-openai" ];
+
   build-system = [ hatchling ];
 
   dependencies = [
