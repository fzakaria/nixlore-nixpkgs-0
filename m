From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/51] paperclip: pin declared job lifetime and reserved listener repairs
Date: Sat, 26 Sep 2026 21:01:07 +0000
Message-ID: <567242.patch.7d0ebf122f4e@nixpkgs.nixlore.dev>
In-Reply-To: <567242@nixpkgs.nixlore.dev>
References: <567242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567242/commits/7d0ebf122f4ed4d7947929b1bf80baa4ea4fa0d6
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bind the hosted candidate with the supported waitForJobs declaration contract and deterministic HTTP2 test listener handoff. Preserve the startup-step diagnostics. Independently verified 8150 source blobs/modes and the source NAR hash; source pnpm, runner Cargo, and normalized packaging pnpm locks remain unchanged. Qualification still requires the exact matching hosted application and raw package/VM gates.
---
 pkgs/by-name/pa/paperclip/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/paperclip/package.nix b/pkgs/by-name/pa/paperclip/package.nix
index 8a3a29d6f10f..69923b869528 100644
--- a/pkgs/by-name/pa/paperclip/package.nix
+++ b/pkgs/by-name/pa/paperclip/package.nix
@@ -33,8 +33,8 @@ let
   src = fetchFromGitHub {
     owner = "caniko";
     repo = "paperclip";
-    rev = "0e777f5996107fe2f2d4a05d8d9d646fb9a46076";
-    hash = "sha256-iB2OBfpoBKtbhRt+jRY2ftOgWNsEj1/dXKcYjY8ku/c=";
+    rev = "078dfacdddd083f5da45ebbee1c3e91d59bfa5b8";
+    hash = "sha256-Azv5UFq6V7Y0WJg1ZyGFrdlSdApubc9j10ErJw9rM40=";
   };
   runtimePath = lib.makeBinPath [
     coreutils
