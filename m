From: "Scott Stephens" <stephens.js@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] tpm2-tools: add scottstephens to maintainers
Date: Wed, 15 Oct 2025 16:28:20 +0000
Message-ID: <452305.patch.e28950323af0@nixpkgs.nixlore.dev>
In-Reply-To: <452305@nixpkgs.nixlore.dev>
References: <452305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452305/commits/e28950323af0b0eb6e58eaa1b93eb584cf7901ff
X-GitHub-Login: scottstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tp/tpm2-tools/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tp/tpm2-tools/package.nix b/pkgs/by-name/tp/tpm2-tools/package.nix
index 363ba53c7b00..9c19a654a637 100644
--- a/pkgs/by-name/tp/tpm2-tools/package.nix
+++ b/pkgs/by-name/tp/tpm2-tools/package.nix
@@ -57,6 +57,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/tpm2-software/tpm2-tools";
     license = licenses.bsd3;
     platforms = platforms.linux;
-    maintainers = [ ];
+    maintainers = with maintainers; [ scottstephens ];
   };
 }
