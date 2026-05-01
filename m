From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] factorial: remove alias usage
Date: Fri, 01 May 2026 23:03:30 +0000
Message-ID: <515652.patch.cb119aa96bc7@nixpkgs.nixlore.dev>
In-Reply-To: <515652@nixpkgs.nixlore.dev>
References: <515652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515652/commits/cb119aa96bc7d1be03e6dbd6b9be4508d2728a81
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opentxl-unwrapped/factorial-test.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/opentxl-unwrapped/factorial-test.nix b/pkgs/by-name/op/opentxl-unwrapped/factorial-test.nix
index 38978a720bf2..e07093db1a09 100644
--- a/pkgs/by-name/op/opentxl-unwrapped/factorial-test.nix
+++ b/pkgs/by-name/op/opentxl-unwrapped/factorial-test.nix
@@ -1,9 +1,9 @@
 {
   lib,
-  runCommandNoCC,
+  runCommand,
   opentxl,
 }:
-runCommandNoCC "opentxl-test"
+runCommand "opentxl-test"
   {
     nativeBuildInputs = [ opentxl ];
     src = lib.sources.sourceByRegex ./. [
