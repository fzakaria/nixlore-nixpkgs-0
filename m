From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] models-dev: 0-unstable-2025-12-03 -> 0-unstable-2025-12-05
Date: Fri, 05 Dec 2025 06:56:43 +0000
Message-ID: <468025.patch.100ce976caf8@nixpkgs.nixlore.dev>
In-Reply-To: <468025@nixpkgs.nixlore.dev>
References: <468025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468025/commits/100ce976caf8da3e5598d62b5dd288e45bb5b646
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/models-dev/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/models-dev/package.nix b/pkgs/by-name/mo/models-dev/package.nix
index b89544834710..b90d1d652057 100644
--- a/pkgs/by-name/mo/models-dev/package.nix
+++ b/pkgs/by-name/mo/models-dev/package.nix
@@ -9,12 +9,12 @@
 }:
 let
   pname = "models-dev";
-  version = "0-unstable-2025-12-03";
+  version = "0-unstable-2025-12-05";
   src = fetchFromGitHub {
     owner = "sst";
     repo = "models.dev";
-    rev = "4a0805d71eaff678cb2f81837ee7a93e15803d3f";
-    hash = "sha256-mmxo2pnXOGbcE7vwoveskMQIdx1drqGwnqX9ugDX01s=";
+    rev = "a9963d76a85c6949cc6e653da7c8b78c88afd47e";
+    hash = "sha256-62HKGnJHprrVMFuZ4qpmAkfWNZI6ZqGx9VDPnSnugZQ=";
     postFetch = lib.optionalString stdenvNoCC.hostPlatform.isLinux ''
       # NOTE: Normalize case-sensitive directory names that cause issues on case-insensitive filesystems
       cp -r "$out/providers/poe/models/openai"/* "$out/providers/poe/models/openAi/"
