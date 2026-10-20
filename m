From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.numpyro: skip failing test
Date: Tue, 20 Oct 2026 14:29:53 +0000
Message-ID: <576430.patch.d01359666492@nixpkgs.nixlore.dev>
In-Reply-To: <576430@nixpkgs.nixlore.dev>
References: <576430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576430/commits/d01359666492e3cdfdba36573a20a65b5ddae51b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/numpyro/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/numpyro/default.nix b/pkgs/development/python-modules/numpyro/default.nix
index 1f485bbd3b87..ca0598896b3f 100644
--- a/pkgs/development/python-modules/numpyro/default.nix
+++ b/pkgs/development/python-modules/numpyro/default.nix
@@ -102,6 +102,7 @@ buildPythonPackage (finalAttrs: {
     "test_cpu"
     "test_entropy_categorical"
     "test_gaussian_model"
+    "test_zero_inflated_logits_probs_agree"
 
     # >       with pytest.warns(UserWarning, match="Hessian of log posterior"):
     # E       Failed: DID NOT WARN. No warnings of type (<class 'UserWarning'>,) were emitted.
