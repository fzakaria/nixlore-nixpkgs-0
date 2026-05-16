From: "Malte Neuss" <malteneuss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] open-webui: Add datasets_3 dependency local transformers text-to-speech (TTS
Date: Sat, 16 May 2026 13:04:17 +0000
Message-ID: <520908.patch.61eb274ceba6@nixpkgs.nixlore.dev>
In-Reply-To: <520908@nixpkgs.nixlore.dev>
References: <520908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520908/commits/61eb274ceba6af6bcb3d9a82c34ce89951342f9e
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b13c4240604d351efa6e0e779ba4518b5e1a3776)
---
 pkgs/by-name/op/open-webui/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/op/open-webui/package.nix b/pkgs/by-name/op/open-webui/package.nix
index af087444bd54..df7c7c319bef 100644
--- a/pkgs/by-name/op/open-webui/package.nix
+++ b/pkgs/by-name/op/open-webui/package.nix
@@ -110,6 +110,7 @@ python3Packages.buildPythonApplication rec {
       chardet
       chromadb
       cryptography
+      datasets_3
       ddgs
       docx2txt
       einops
