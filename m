From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diffoscope: switch from progressbar33 to progressbar
Date: Mon, 01 Jun 2026 18:03:47 +0000
Message-ID: <526811.patch.ea45ea1272df@nixpkgs.nixlore.dev>
In-Reply-To: <526811@nixpkgs.nixlore.dev>
References: <526811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526811/commits/ea45ea1272df7b49c39ff4039ebd40f8c69addb5
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/diffoscope/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/di/diffoscope/package.nix b/pkgs/by-name/di/diffoscope/package.nix
index 20e30df4e5ea..a9901d63de22 100644
--- a/pkgs/by-name/di/diffoscope/package.nix
+++ b/pkgs/by-name/di/diffoscope/package.nix
@@ -202,7 +202,7 @@ python.pkgs.buildPythonApplication rec {
       jsbeautifier
       jsondiff
       libarchive-c
-      progressbar33
+      progressbar
       pypdf
       python-magic
       pyxattr
