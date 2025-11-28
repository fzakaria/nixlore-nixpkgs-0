From: "DomagojAlaber" <DomagojAlaber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] models-dev: 0-unstable-2025-11-26 -> 0-unstable-2025-11-28
Date: Fri, 28 Nov 2025 22:24:06 +0000
Message-ID: <466080.patch.0d4d2be543a3@nixpkgs.nixlore.dev>
In-Reply-To: <466080@nixpkgs.nixlore.dev>
References: <466080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466080/commits/0d4d2be543a3a98d0d8b31644fb707bf89323e60
X-GitHub-Login: DomagojAlaber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/models-dev/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/models-dev/package.nix b/pkgs/by-name/mo/models-dev/package.nix
index 1b7ada938b19..164a5743049e 100644
--- a/pkgs/by-name/mo/models-dev/package.nix
+++ b/pkgs/by-name/mo/models-dev/package.nix
@@ -9,12 +9,12 @@
 }:
 let
   pname = "models-dev";
-  version = "0-unstable-2025-11-26";
+  version = "0-unstable-2025-11-28";
   src = fetchFromGitHub {
     owner = "sst";
     repo = "models.dev";
-    rev = "03aa3bdfee0ece2dc8ce5192f4ec69dd76a5b298";
-    hash = "sha256-YcfsdeVIZXdztcwIamV/syQj2AXlWT0yw/tpIUingBU=";
+    rev = "48358b91b776d0bd34cbbc4c70e7ac5ce827b916";
+    hash = "sha256-Pvtc32s/p19Pg8JACSEmxj6Ldc5vl8ZOXiPbJ3ZAUqQ=";
     postFetch = lib.optionalString stdenvNoCC.hostPlatform.isLinux ''
       # NOTE: Normalize case-sensitive directory names that cause issues on case-insensitive filesystems
       cp -r "$out/providers/poe/models/openai"/* "$out/providers/poe/models/openAi/"
