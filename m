From: "Malte Neuss" <malteneuss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] open-webui: Add datasets_3 dependency local transformers text-to-speech (TTS
Date: Mon, 13 Apr 2026 19:59:06 +0000
Message-ID: <509699.patch.b13c4240604d@nixpkgs.nixlore.dev>
In-Reply-To: <509699@nixpkgs.nixlore.dev>
References: <509699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509699/commits/b13c4240604d351efa6e0e779ba4518b5e1a3776
X-GitHub-Login: malteneuss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/open-webui/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/op/open-webui/package.nix b/pkgs/by-name/op/open-webui/package.nix
index a991041d96ed..1988207236b8 100644
--- a/pkgs/by-name/op/open-webui/package.nix
+++ b/pkgs/by-name/op/open-webui/package.nix
@@ -110,6 +110,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       chardet
       chromadb
       cryptography
+      datasets_3
       ddgs
       docx2txt
       einops
