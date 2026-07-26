From: "Malix - Alix Brunet" <alixbrunetcontact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maia3: document postPatch
Date: Sun, 26 Jul 2026 02:16:15 +0000
Message-ID: <545823.patch.4326adcdcf0e@nixpkgs.nixlore.dev>
In-Reply-To: <545823@nixpkgs.nixlore.dev>
References: <545823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545823/commits/4326adcdcf0eb52931dcd65234a731009a2bf073
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/maia3/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/maia3/default.nix b/pkgs/development/python-modules/maia3/default.nix
index fd8cc88b1168..14659e5e6f3e 100644
--- a/pkgs/development/python-modules/maia3/default.nix
+++ b/pkgs/development/python-modules/maia3/default.nix
@@ -23,6 +23,7 @@ buildPythonPackage (finalAttrs: {
 
   __structuredAttrs = true;
 
+  # to be updated and removed when https://github.com/CSSLab/maia3/pull/10 is merged
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail '"python-chess"' '"chess"'
