From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] retry: 1.0.6 -> 1.0.7
Date: Sun, 25 Oct 2026 13:30:41 +0000
Message-ID: <578800.patch.97e9849bef09@nixpkgs.nixlore.dev>
In-Reply-To: <578800@nixpkgs.nixlore.dev>
References: <578800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578800/commits/97e9849bef092d8fbe56ee667250b11a8b46d080
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/retry/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/retry/package.nix b/pkgs/by-name/re/retry/package.nix
index d32ab430dd39..f4525c50c801 100644
--- a/pkgs/by-name/re/retry/package.nix
+++ b/pkgs/by-name/re/retry/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation rec {
   pname = "retry";
-  version = "1.0.6";
+  version = "1.0.7";
 
   src = fetchFromGitHub {
     owner = "minfrin";
     repo = "retry";
     rev = "${pname}-${version}";
-    hash = "sha256-26sSjz4UE7TVP66foVhDFTNNzdh/6OY6CaFS/544RQU=";
+    hash = "sha256-zUkOESB8UAt/i5koLq54FUeMHkjzFxaTHpGfui7zD2g=";
   };
 
   nativeBuildInputs = [
