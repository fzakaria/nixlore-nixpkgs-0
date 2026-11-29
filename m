From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] valeStyles.alex: 0.2.3 -> 0.3.0
Date: Sun, 29 Nov 2026 20:27:55 +0000
Message-ID: <595209.patch.00c3db38124c@nixpkgs.nixlore.dev>
In-Reply-To: <595209@nixpkgs.nixlore.dev>
References: <595209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595209/commits/00c3db38124c36e9b3b26f2b4cb3f76d371c085e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vale/styles.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/va/vale/styles.nix b/pkgs/by-name/va/vale/styles.nix
index 2a1858c48a35..25bcbf2d10d0 100644
--- a/pkgs/by-name/va/vale/styles.nix
+++ b/pkgs/by-name/va/vale/styles.nix
@@ -46,12 +46,12 @@ in
 {
   alex = buildStyle rec {
     name = "alex";
-    version = "0.2.3";
+    version = "0.3.0";
     src = fetchFromGitHub {
       owner = "errata-ai";
       repo = "alex";
       rev = "v${version}";
-      hash = "sha256-p0CQg6ZLusSKr57SugwlnoDEoPNVY3UIM8rHHxOL2l0=";
+      hash = "sha256-mCkk50GwmiI4mVClWWCSMj/e3IBKOBej5tUDi2UG6U8=";
     };
     meta = {
       description = "Vale-compatible implementation of the guidelines enforced by the alex linter";
