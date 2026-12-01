From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: clarify licenses.AND should be used for packages with multiple differing-license components
Date: Tue, 01 Dec 2026 07:06:44 +0000
Message-ID: <595983.patch.0072f6dc686f@nixpkgs.nixlore.dev>
In-Reply-To: <595983@nixpkgs.nixlore.dev>
References: <595983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595983/commits/0072f6dc686f22a32d2c4343f3702b4fa4b2cecc
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/stdenv/meta.chapter.md | 1 +
 1 file changed, 1 insertion(+)

diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
index b14fb13267a9..74b0eae6f21e 100644
--- a/doc/stdenv/meta.chapter.md
+++ b/doc/stdenv/meta.chapter.md
@@ -84,6 +84,7 @@ The following are all valid examples:
 - Multiple licenses covering the same part of a package, where users can select which to use: `with lib.licenses; OR [ mit asl20 ]`.
 - Multiple licenses covering a package, where users are bound by the obligations of all: `with lib.licenses; AND [ bsd3 cc0 ]`.
   - This applies when the package directly incorporates code under another license.
+  - This applies when the package has multiple output components under different licenses, such as a separate library and CLI tool.
 
 These compound licenses may also be combined within each other: `with lib.licenses; AND [ (OR [ mit asl20 ]) gpl3Plus ]`.
 See [Multiple Licenses](#sec-meta-license-multiple) for the full set of license operators.
