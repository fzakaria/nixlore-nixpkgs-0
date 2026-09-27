From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] libnvme: modernize
Date: Sun, 27 Sep 2026 20:41:08 +0000
Message-ID: <567637.patch.277a939fa47f@nixpkgs.nixlore.dev>
In-Reply-To: <567637@nixpkgs.nixlore.dev>
References: <567637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567637/commits/277a939fa47f91cdef7ce609a44269911a033481
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libnvme/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libnvme/package.nix b/pkgs/by-name/li/libnvme/package.nix
index c17ae390c0d6..ee0540c7ea3e 100644
--- a/pkgs/by-name/li/libnvme/package.nix
+++ b/pkgs/by-name/li/libnvme/package.nix
@@ -27,6 +27,8 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "libnvme";
   version = "1.16.2";
 
+  __structuredAttrs = true;
+  strictDeps = true;
 
   outputs = [
     "out"
