From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] forgejo-lts: 11.0.14 -> 11.0.15
Date: Wed, 10 Jun 2026 09:56:14 +0000
Message-ID: <530288.patch.37d0bb023f4c@nixpkgs.nixlore.dev>
In-Reply-To: <530288@nixpkgs.nixlore.dev>
References: <530288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530288/commits/37d0bb023f4ca9549cb5536db8cb3da37d39ab1b
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/forgejo/lts.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fo/forgejo/lts.nix b/pkgs/by-name/fo/forgejo/lts.nix
index 4e15881b6965..c2e8816b821a 100644
--- a/pkgs/by-name/fo/forgejo/lts.nix
+++ b/pkgs/by-name/fo/forgejo/lts.nix
@@ -1,8 +1,8 @@
 import ./generic.nix {
-  version = "11.0.14";
-  hash = "sha256-rFF+naEEvTj1UqcX8Y2UTHGcBdM8mGgZWJgcC69jdxQ=";
-  npmDepsHash = "sha256-B5ndsIk9Jntu7f7w6NrsBxfFSxhYFeq1NfXTtzckklw=";
-  vendorHash = "sha256-bdp3Qy/09qa/bwPUIDmdrJXma39zdgovIZqENo+AVyY=";
+  version = "11.0.15";
+  hash = "sha256-zClEFsf/DisvaDIFtHKLw4GXKpcGnmtR0XaSzKc+PdA=";
+  npmDepsHash = "sha256-6tX/JCWJAYyboeRv5fb59wGnLTCdSYfGYDu0lJy5EQk=";
+  vendorHash = "sha256-w49FOP3ZUbme0eZ+KPs6EVvDh9eljgghDND+xr+Pdkc=";
   lts = true;
   nixUpdateExtraArgs = [
     "--override-filename"
