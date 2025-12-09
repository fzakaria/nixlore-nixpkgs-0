From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] models-dev: 0-unstable-2025-12-05 -> 0-unstable-2025-12-09
Date: Tue, 09 Dec 2025 18:19:20 +0000
Message-ID: <469367.patch.37afcfe2a721@nixpkgs.nixlore.dev>
In-Reply-To: <469367@nixpkgs.nixlore.dev>
References: <469367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469367/commits/37afcfe2a7210aeb2cbc5d109f884ce5a71bc9b6
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/models-dev/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/models-dev/package.nix b/pkgs/by-name/mo/models-dev/package.nix
index b90d1d652057..7140d0d231af 100644
--- a/pkgs/by-name/mo/models-dev/package.nix
+++ b/pkgs/by-name/mo/models-dev/package.nix
@@ -9,12 +9,12 @@
 }:
 let
   pname = "models-dev";
-  version = "0-unstable-2025-12-05";
+  version = "0-unstable-2025-12-09";
   src = fetchFromGitHub {
     owner = "sst";
     repo = "models.dev";
-    rev = "a9963d76a85c6949cc6e653da7c8b78c88afd47e";
-    hash = "sha256-62HKGnJHprrVMFuZ4qpmAkfWNZI6ZqGx9VDPnSnugZQ=";
+    rev = "597350692c84a6c32f86fde05e310566a417099e";
+    hash = "sha256-m3tegpyPT5yX6IqgJG9+YpmyQ7rBd9H+USS3YDLizsM=";
     postFetch = lib.optionalString stdenvNoCC.hostPlatform.isLinux ''
       # NOTE: Normalize case-sensitive directory names that cause issues on case-insensitive filesystems
       cp -r "$out/providers/poe/models/openai"/* "$out/providers/poe/models/openAi/"
