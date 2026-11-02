From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] frigate: cosmetic cleanup
Date: Mon, 02 Nov 2026 07:54:23 +0000
Message-ID: <582127.patch.13ceb51bc3ed@nixpkgs.nixlore.dev>
In-Reply-To: <582127@nixpkgs.nixlore.dev>
References: <582127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582127/commits/13ceb51bc3ed9eb75d0e495df22dec309604f293
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/frigate/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fr/frigate/package.nix b/pkgs/by-name/fr/frigate/package.nix
index 11ff28ecaf96..18611bf2795c 100644
--- a/pkgs/by-name/fr/frigate/package.nix
+++ b/pkgs/by-name/fr/frigate/package.nix
@@ -35,7 +35,7 @@ let
           # Account for divergences with the main `tokenizers` derivation:
           postPatch = "";
           # datasets>=5 is incompatible with huggingface-hub_0
-          nativeCheckInputs = builtins.filter (p: (p.pname or "") != "datasets") oldAttrs.nativeCheckInputs;
+          nativeCheckInputs = builtins.filter (p: p.pname or "" != "datasets") oldAttrs.nativeCheckInputs;
           disabledTestPaths = [
             # ModuleNotFoundError: No module named 'datasets'
             "benches/test_tiktoken.py"
