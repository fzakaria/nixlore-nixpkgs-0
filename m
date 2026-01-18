From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] release-small: fix typo
Date: Sun, 18 Jan 2026 15:22:10 +0000
Message-ID: <481345.patch.d620fb79c66a@nixpkgs.nixlore.dev>
In-Reply-To: <481345@nixpkgs.nixlore.dev>
References: <481345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481345/commits/d620fb79c66a7b5223e583397930d84fbeb0a02e
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/release-small.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/release-small.nix b/nixos/release-small.nix
index 4a28503e149b..461afb49d4db 100644
--- a/nixos/release-small.nix
+++ b/nixos/release-small.nix
@@ -167,7 +167,7 @@ rec {
           "nixos.tests.proxy"
           "nixos.tests.simple"
           "nixpkgs.jdk"
-          "nixpkgs.tetsts.stdenv.tests-stdenv-gcc-stageCompare"
+          "nixpkgs.tests.stdenv.tests-stdenv-gcc-stageCompare"
           "nixpkgs.opensshTest"
         ])
       ];
