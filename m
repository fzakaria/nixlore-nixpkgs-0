From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libinput: modernize
Date: Sun, 09 Aug 2026 12:21:37 +0000
Message-ID: <550766.patch.2e024ebe0817@nixpkgs.nixlore.dev>
In-Reply-To: <550766@nixpkgs.nixlore.dev>
References: <550766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550766/commits/2e024ebe0817cacc968c82264ece35fe9980a3fd
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libinput/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libinput/package.nix b/pkgs/by-name/li/libinput/package.nix
index b09cee98326a..4df4df9a261d 100644
--- a/pkgs/by-name/li/libinput/package.nix
+++ b/pkgs/by-name/li/libinput/package.nix
@@ -148,6 +148,8 @@ stdenv.mkDerivation (finalAttrs: {
     sed -i "/install_emptydir(dir_etc \/ 'libinput')/d" meson.build
   '';
 
+  __structuredAttrs = true;
+
   passthru = {
     tests = {
       libinput-module = nixosTests.libinput;
