From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openobserve: fix build with system aws-lc
Date: Wed, 18 Nov 2026 07:00:21 +0000
Message-ID: <589776.patch.82ea5c3c438d@nixpkgs.nixlore.dev>
In-Reply-To: <589776@nixpkgs.nixlore.dev>
References: <589776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589776/commits/82ea5c3c438d6ee13a4a749af84cac281ef6ba76
X-GitHub-Login: LorenzBischof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/op/openobserve/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/op/openobserve/package.nix b/pkgs/by-name/op/openobserve/package.nix
index 07da467a226b..e4fd6bd733a6 100644
--- a/pkgs/by-name/op/openobserve/package.nix
+++ b/pkgs/by-name/op/openobserve/package.nix
@@ -4,6 +4,7 @@
   rustPlatform,
   fetchFromGitHub,
   fetchurl,
+  aws-lc,
   pkg-config,
   protobuf,
   bzip2,
@@ -171,6 +172,7 @@ else
       ];
 
       buildInputs = [
+        aws-lc
         bzip2
         oniguruma
         sqlite
