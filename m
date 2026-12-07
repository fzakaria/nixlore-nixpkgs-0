From: "fsagbuya" <fa@m-labs.ph>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixops_unstable_minimal: 2.0.0 (2025-12-28) -> 2.0.0 (2026-12-02)
Date: Mon, 07 Dec 2026 21:38:47 +0000
Message-ID: <598941.patch.470913315686@nixpkgs.nixlore.dev>
In-Reply-To: <598941@nixpkgs.nixlore.dev>
References: <598941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598941/commits/470913315686ef22d63e0fa309b7fefe63122124
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 10bd4515e4fb1690b7bdcbb1f2ed4cd9b39291a5)
---
 pkgs/applications/networking/cluster/nixops/unwrapped.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/cluster/nixops/unwrapped.nix b/pkgs/applications/networking/cluster/nixops/unwrapped.nix
index ff61b3e6196d..fff08088a779 100644
--- a/pkgs/applications/networking/cluster/nixops/unwrapped.nix
+++ b/pkgs/applications/networking/cluster/nixops/unwrapped.nix
@@ -14,14 +14,14 @@
 
 buildPythonApplication rec {
   pname = "nixops";
-  version = "2.0.0-unstable-2025-12-28";
+  version = "2.0.0-unstable-2026-12-02";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "NixOS";
     repo = "nixops";
-    rev = "fd4b8031dbaf753545188b7c380194e47604dbac";
-    hash = "sha256-BYCCULov1/Mu5Tp4N1voQFPVWsWVyKhlQoH+I7IJnuE=";
+    rev = "6182fc130c0266a9e3ee7563ce05c9edbb41f788";
+    hash = "sha256-hajIHyl540JJ82amdV92X14kqt59BJ7zjfxdOE2xqyA=";
   };
 
   postPatch = ''
