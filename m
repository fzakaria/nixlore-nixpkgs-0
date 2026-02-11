From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hiera-eyaml: set version
Date: Wed, 11 Feb 2026 22:34:47 +0000
Message-ID: <489565.patch.3038938c86f7@nixpkgs.nixlore.dev>
In-Reply-To: <489565@nixpkgs.nixlore.dev>
References: <489565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489565/commits/3038938c86f70a2f18a116d95f3223b2b266019a
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/hiera-eyaml/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/hi/hiera-eyaml/package.nix b/pkgs/by-name/hi/hiera-eyaml/package.nix
index de799bb8bead..2d7fcfd4841b 100644
--- a/pkgs/by-name/hi/hiera-eyaml/package.nix
+++ b/pkgs/by-name/hi/hiera-eyaml/package.nix
@@ -8,6 +8,7 @@
 bundlerEnv {
   inherit ruby;
   pname = "hiera-eyaml";
+  version = "4.3.0";
   gemdir = ./.;
 
   passthru.updateScript = bundlerUpdateScript "hiera-eyaml";
