From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.modelscope: mark CVE-2026-84202
Date: Sat, 05 Sep 2026 21:04:51 +0000
Message-ID: <560326.patch.4a6afa6e1ed3@nixpkgs.nixlore.dev>
In-Reply-To: <560326@nixpkgs.nixlore.dev>
References: <560326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560326/commits/4a6afa6e1ed3c62eb78ae82d163ee42440c68d20
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #559073.
---
 pkgs/development/python-modules/modelscope/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/modelscope/default.nix b/pkgs/development/python-modules/modelscope/default.nix
index a666540911c1..8e55bf9f9104 100644
--- a/pkgs/development/python-modules/modelscope/default.nix
+++ b/pkgs/development/python-modules/modelscope/default.nix
@@ -47,5 +47,8 @@ buildPythonPackage (finalAttrs: {
       doronbehar
       ryan4yin
     ];
+    knownVulnerabilities = [
+      "CVE-2026-84202: Unsafe YAML Deserialization in Model Config Loading"
+    ];
   };
 })
