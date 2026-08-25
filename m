From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tcping-go: fix invalid unstable version scheme
Date: Tue, 25 Aug 2026 13:11:34 +0000
Message-ID: <556404.patch.ecb8fe1f5e9d@nixpkgs.nixlore.dev>
In-Reply-To: <556404@nixpkgs.nixlore.dev>
References: <556404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556404/commits/ecb8fe1f5e9dce7aa6eca89ff09aae49e61b9020
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of https://github.com/NixOS/nixpkgs/issues/541820
---
 pkgs/by-name/tc/tcping-go/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tc/tcping-go/package.nix b/pkgs/by-name/tc/tcping-go/package.nix
index d1c8366e460a..46922e34fd77 100644
--- a/pkgs/by-name/tc/tcping-go/package.nix
+++ b/pkgs/by-name/tc/tcping-go/package.nix
@@ -6,7 +6,7 @@
 
 buildGoModule {
   pname = "tcping-go";
-  version = "unstable-2022-05-28";
+  version = "0.1.1-unstable-2022-05-28";
 
   src = fetchFromGitHub {
     owner = "cloverstd";
