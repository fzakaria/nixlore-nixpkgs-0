From: "Soumyadip Sarkar" <soumyadip@soumyadipsarkar.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: fixed typo in python-interpreter-table.nix
Date: Mon, 13 Oct 2025 21:03:38 +0000
Message-ID: <451794.patch.60e29dadaefb@nixpkgs.nixlore.dev>
In-Reply-To: <451794@nixpkgs.nixlore.dev>
References: <451794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451794/commits/60e29dadaefb3bc678d9a8c9ed4cba83252fddc9
X-GitHub-Login: neuralsorcerer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/doc-support/python-interpreter-table.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/doc/doc-support/python-interpreter-table.nix b/doc/doc-support/python-interpreter-table.nix
index 0ea478812872..84e6c7003616 100644
--- a/doc/doc-support/python-interpreter-table.nix
+++ b/doc/doc-support/python-interpreter-table.nix
@@ -61,7 +61,7 @@ let
 
 in
 writeText "python-interpreter-table.md" ''
-  | Package | Aliases | Interpeter |
-  |---------|---------|------------|
+  | Package | Aliases | Interpreter |
+  |---------|---------|-------------|
   ${toMarkdown result}
 ''
