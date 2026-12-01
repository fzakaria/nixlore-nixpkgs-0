From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lmstudio-bionic: 1.2.2-3 -> 1.2.3-7
Date: Tue, 01 Dec 2026 04:36:18 +0000
Message-ID: <595940.patch.138272fa92a4@nixpkgs.nixlore.dev>
In-Reply-To: <595940@nixpkgs.nixlore.dev>
References: <595940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595940/commits/138272fa92a46fffa87a993fd41acd26c753c742
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lm/lmstudio-bionic/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/lm/lmstudio-bionic/package.nix b/pkgs/by-name/lm/lmstudio-bionic/package.nix
index 5e10f8db456f..7f20c15c94c4 100644
--- a/pkgs/by-name/lm/lmstudio-bionic/package.nix
+++ b/pkgs/by-name/lm/lmstudio-bionic/package.nix
@@ -7,12 +7,12 @@
 let
   pname = "lmstudio-bionic";
 
-  version_aarch64-darwin = "1.2.2-3";
-  hash_aarch64-darwin = "sha256-8TiUOb2AY9LLCeAywL4zq8jPW7zbN2TrLmMWsgSLswI=";
-  version_x86_64-linux = "1.2.2-3";
-  hash_x86_64-linux = "sha256-KjGPifqlxw/T+RzyDbMpDOQhG8gaYEQKcKXZln+aW70=";
-  version_aarch64-linux = "1.2.2-3";
-  hash_aarch64-linux = "sha256-NpkL2OXww3g4LNgRbYabDOcQY92YHvFHbn7XT+swsHA=";
+  version_aarch64-darwin = "1.2.3-7";
+  hash_aarch64-darwin = "sha256-4nJtdWhM36yKJ4aYh9p2mNzStXviPQgYwlkbNMiMv6c=";
+  version_x86_64-linux = "1.2.3-7";
+  hash_x86_64-linux = "sha256-XQCq4LR7IVkc/DoTPRmcFAexPJ1b7bjCBB/KyqBeXU0=";
+  version_aarch64-linux = "1.2.3-7";
+  hash_aarch64-linux = "sha256-aJG/tjZYyxtMI2jVOTdMmAkGaFSIK3mYu+bf0yVXGmM=";
 
   meta = {
     description = "Bionic is an easy to use desktop app for experimenting with local and open-source Large Language Models (LLMs)";
