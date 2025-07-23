From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vectorcode: disable broken test in embedded chromadb
Date: Wed, 23 Jul 2025 22:39:58 +0000
Message-ID: <427892.patch.e06d31bc764e@nixpkgs.nixlore.dev>
In-Reply-To: <427892@nixpkgs.nixlore.dev>
References: <427892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427892/commits/e06d31bc764ed97c528bdd9967aebfe0c2967edf
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vectorcode/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ve/vectorcode/package.nix b/pkgs/by-name/ve/vectorcode/package.nix
index 9be1cb1e58ea..385a55f6dfa9 100644
--- a/pkgs/by-name/ve/vectorcode/package.nix
+++ b/pkgs/by-name/ve/vectorcode/package.nix
@@ -85,6 +85,7 @@ let
           # ValueError: An instance of Chroma already exists for ephemeral with different settings
           "chromadb/test/test_chroma.py"
           "chromadb/test/test_client.py"
+          "chromadb/test/ef/test_multimodal_ef.py"
         ];
       });
     };
