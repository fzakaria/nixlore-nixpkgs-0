From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] models-dev: 0-unstable-2025-12-02 -> 0-unstable-2025-12-03
Date: Thu, 04 Dec 2025 03:15:32 +0000
Message-ID: <467714.patch.93a16668a359@nixpkgs.nixlore.dev>
In-Reply-To: <467714@nixpkgs.nixlore.dev>
References: <467714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467714/commits/93a16668a35953095731c66ff5c0723d9555e038
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/models-dev/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/models-dev/package.nix b/pkgs/by-name/mo/models-dev/package.nix
index 9d22a3cf24ec..b89544834710 100644
--- a/pkgs/by-name/mo/models-dev/package.nix
+++ b/pkgs/by-name/mo/models-dev/package.nix
@@ -9,12 +9,12 @@
 }:
 let
   pname = "models-dev";
-  version = "0-unstable-2025-12-02";
+  version = "0-unstable-2025-12-03";
   src = fetchFromGitHub {
     owner = "sst";
     repo = "models.dev";
-    rev = "8bd2b3595f0731c4db5b6fb629655bdb7a23d78b";
-    hash = "sha256-SNnqbC1XbeO9f8wSMHPIfdKkgyNbTTM6Lu4IVj9fTDQ=";
+    rev = "4a0805d71eaff678cb2f81837ee7a93e15803d3f";
+    hash = "sha256-mmxo2pnXOGbcE7vwoveskMQIdx1drqGwnqX9ugDX01s=";
     postFetch = lib.optionalString stdenvNoCC.hostPlatform.isLinux ''
       # NOTE: Normalize case-sensitive directory names that cause issues on case-insensitive filesystems
       cp -r "$out/providers/poe/models/openai"/* "$out/providers/poe/models/openAi/"
