From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/17] python3Packages.litellm: relax huggingface-hub dependency
Date: Thu, 01 Oct 2026 08:54:52 +0000
Message-ID: <568954.patch.257b8ab5d188@nixpkgs.nixlore.dev>
In-Reply-To: <568954@nixpkgs.nixlore.dev>
References: <568954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568954/commits/257b8ab5d188a69bfbc2ec946ad4d761e8e26e36
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/python-modules/litellm/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/litellm/default.nix b/pkgs/development/python-modules/litellm/default.nix
index 1027bf4be94c..887d4c1e2388 100644
--- a/pkgs/development/python-modules/litellm/default.nix
+++ b/pkgs/development/python-modules/litellm/default.nix
@@ -227,6 +227,7 @@ buildPythonPackage (finalAttrs: {
     "boto3"
     "certifi"
     "click"
+    "huggingface-hub"
     "importlib-metadata"
     "jsonschema"
     "openai"
