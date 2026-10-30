From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] hunspellDictsChromium: add pt_PT and pt_BR dictionaries
Date: Fri, 30 Oct 2026 01:25:26 +0000
Message-ID: <580768.patch.5bd2c0bd65d7@nixpkgs.nixlore.dev>
In-Reply-To: <580768@nixpkgs.nixlore.dev>
References: <580768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580768/commits/5bd2c0bd65d7ee4159e6e5ed5bcfcb684f1ffaab
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Joao Trindade <trindade.joao@gmail.com>
---
 .../hu/hunspell/dictionaries-chromium.nix        | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/by-name/hu/hunspell/dictionaries-chromium.nix b/pkgs/by-name/hu/hunspell/dictionaries-chromium.nix
index 8ecb74433451..dd0520917534 100644
--- a/pkgs/by-name/hu/hunspell/dictionaries-chromium.nix
+++ b/pkgs/by-name/hu/hunspell/dictionaries-chromium.nix
@@ -101,4 +101,20 @@ rec {
     dictFileName = "sv-SE-3-0.bdic";
     shortDescription = "Swedish (Sweden)";
   };
+
+  # PORTUGUESE
+
+  pt_PT = pt-pt;
+  pt-pt = mkDictFromChromium {
+    shortName = "pt-pt";
+    dictFileName = "pt-PT-3-0.bdic";
+    shortDescription = "Portuguese (Portugal)";
+  };
+
+  pt_BR = pt-br;
+  pt-br = mkDictFromChromium {
+    shortName = "pt-br";
+    dictFileName = "pt-BR-3-0.bdic";
+    shortDescription = "Portuguese (Brazil)";
+  };
 }
