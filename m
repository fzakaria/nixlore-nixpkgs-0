From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] libselinux: enable structuredAttrs
Date: Sat, 21 Nov 2026 16:25:58 +0000
Message-ID: <591376.patch.3242f8d99cb2@nixpkgs.nixlore.dev>
In-Reply-To: <591376@nixpkgs.nixlore.dev>
References: <591376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591376/commits/3242f8d99cb22854da2a19881d903591858be944
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libselinux/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libselinux/package.nix b/pkgs/by-name/li/libselinux/package.nix
index 093d9f78e619..e628f0486a38 100644
--- a/pkgs/by-name/li/libselinux/package.nix
+++ b/pkgs/by-name/li/libselinux/package.nix
@@ -121,6 +121,8 @@ stdenv.mkDerivation (finalAttrs: {
     popd
   '';
 
+  __structuredAttrs = true;
+
   passthru = {
     updateScript = gitUpdater {
       url = "https://github.com/SELinuxProject/selinux";
