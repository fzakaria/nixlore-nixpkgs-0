From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] passphrase2pgp: enable structuredAttrs
Date: Thu, 15 Oct 2026 21:49:52 +0000
Message-ID: <574625.patch.e4950324fff3@nixpkgs.nixlore.dev>
In-Reply-To: <574625@nixpkgs.nixlore.dev>
References: <574625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574625/commits/e4950324fff34a8b686dbdda8cae20772c7c0509
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/passphrase2pgp/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pa/passphrase2pgp/package.nix b/pkgs/by-name/pa/passphrase2pgp/package.nix
index 308e9059a0c9..ef4c1f56ecd9 100644
--- a/pkgs/by-name/pa/passphrase2pgp/package.nix
+++ b/pkgs/by-name/pa/passphrase2pgp/package.nix
@@ -9,6 +9,8 @@ buildGoModule (finalAttrs: {
   pname = "passphrase2pgp";
   version = "1.3.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "skeeto";
     repo = "passphrase2pgp";
