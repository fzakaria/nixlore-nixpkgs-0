From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] .editorconfig: don't force final newline for JSON
Date: Wed, 14 Jan 2026 21:11:59 +0000
Message-ID: <480163.patch.1d914bc2f1ef@nixpkgs.nixlore.dev>
In-Reply-To: <480163@nixpkgs.nixlore.dev>
References: <480163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480163/commits/1d914bc2f1ef2e50d0499227eaceb2a421575ede
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

JSON is often automatically generated and adding a final newline is a
manual step, that we shouldn't enforce.
---
 .editorconfig | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.editorconfig b/.editorconfig
index 6844b559c7b5..3a2159d33734 100644
--- a/.editorconfig
+++ b/.editorconfig
@@ -64,6 +64,9 @@ insert_final_newline = unset
 end_of_line = unset
 trim_trailing_whitespace = unset
 
+[*.json]
+insert_final_newline = unset
+
 [*.lock]
 indent_size = unset
 
