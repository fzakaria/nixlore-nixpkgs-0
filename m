From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] python3Packages.esphome: add maintainer tmarkus
Date: Wed, 01 Jul 2026 10:27:22 +0000
Message-ID: <537354.patch.3258da30bdb7@nixpkgs.nixlore.dev>
In-Reply-To: <537354@nixpkgs.nixlore.dev>
References: <537354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537354/commits/3258da30bdb7c910a73464d2370bd6a78fc852df
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/esphome/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/esphome/default.nix b/pkgs/development/python-modules/esphome/default.nix
index 094308235c92..f091349d3a19 100644
--- a/pkgs/development/python-modules/esphome/default.nix
+++ b/pkgs/development/python-modules/esphome/default.nix
@@ -260,6 +260,7 @@ buildPythonPackage (finalAttrs: {
       picnoir
       thanegill
       karlbeecken
+      tmarkus
     ];
     mainProgram = "esphome";
   };
