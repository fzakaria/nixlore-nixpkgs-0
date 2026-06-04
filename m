From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pixel-code: enable strictDeps
Date: Thu, 04 Jun 2026 00:15:11 +0000
Message-ID: <527795.patch.9e30929df5f3@nixpkgs.nixlore.dev>
In-Reply-To: <527795@nixpkgs.nixlore.dev>
References: <527795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527795/commits/9e30929df5f3dc07dde69853395d476753304c1b
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pixel-code/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pi/pixel-code/package.nix b/pkgs/by-name/pi/pixel-code/package.nix
index f569e9424405..14b95041f5c6 100644
--- a/pkgs/by-name/pi/pixel-code/package.nix
+++ b/pkgs/by-name/pi/pixel-code/package.nix
@@ -23,6 +23,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-jpOj6MndjCTTPESIjh3VJW1FKK5n99W8GBgPqloaKFM=";
   };
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     (python3.withPackages (
       ps: with ps; [
