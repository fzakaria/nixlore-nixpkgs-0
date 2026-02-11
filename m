From: "PedroBrantes" <58346706+PedroBrantes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python3Packages.spacy-models: expose en_core_web_lg
Date: Wed, 11 Feb 2026 01:50:06 +0000
Message-ID: <489276.patch.9eeba77b2761@nixpkgs.nixlore.dev>
In-Reply-To: <489276@nixpkgs.nixlore.dev>
References: <489276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489276/commits/9eeba77b2761032bb55452723a5e9131d09b1e68
X-GitHub-Login: pedrobrantes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index be5c5af23f4f..63c06d413eb4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17631,6 +17631,8 @@ self: super: with self; {
 
   spacy-models = callPackage ../development/python-modules/spacy/models.nix { inherit (pkgs) jq; };
 
+  en_core_web_lg = spacy-models.en_core_web_lg;
+
   spacy-pkuseg = callPackage ../development/python-modules/spacy-pkuseg { };
 
   spacy-transformers = callPackage ../development/python-modules/spacy-transformers { };
