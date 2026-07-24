From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] grayjay: enable __structuredAttrs and strictDeps
Date: Fri, 24 Jul 2026 22:53:40 +0000
Message-ID: <545422.patch.3c3142d79b26@nixpkgs.nixlore.dev>
In-Reply-To: <545422@nixpkgs.nixlore.dev>
References: <545422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545422/commits/3c3142d79b26096babdfc5b1d934aae0967f2cfa
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grayjay/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gr/grayjay/package.nix b/pkgs/by-name/gr/grayjay/package.nix
index e24d2cb080d0..e7b2a8be22d4 100644
--- a/pkgs/by-name/gr/grayjay/package.nix
+++ b/pkgs/by-name/gr/grayjay/package.nix
@@ -67,6 +67,8 @@ buildDotnetModule (finalAttrs: {
 
   frontend = grayjay-frontend;
 
+  __structuredAttrs = true;
+  strictDeps = true;
   buildInputs = [
     openssl
     libgbm
