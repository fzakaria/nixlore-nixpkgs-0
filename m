From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] synapse-bt: fix invalid unstable version scheme
Date: Tue, 25 Aug 2026 13:01:00 +0000
Message-ID: <556397.patch.f4cefcb83266@nixpkgs.nixlore.dev>
In-Reply-To: <556397@nixpkgs.nixlore.dev>
References: <556397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556397/commits/f4cefcb832664b256ed962970c3021632d967be8
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of https://github.com/NixOS/nixpkgs/issues/541820
---
 pkgs/by-name/sy/synapse-bt/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sy/synapse-bt/package.nix b/pkgs/by-name/sy/synapse-bt/package.nix
index 4d0c63eb0290..f2730b4a49dc 100644
--- a/pkgs/by-name/sy/synapse-bt/package.nix
+++ b/pkgs/by-name/sy/synapse-bt/package.nix
@@ -8,7 +8,7 @@
 
 rustPlatform.buildRustPackage {
   pname = "synapse-bt";
-  version = "unstable-2023-02-16";
+  version = "1.0-unstable-2023-02-06";
 
   src = fetchFromGitHub {
     owner = "Luminarys";
