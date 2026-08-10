From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] pkg-config: enable structuredAttrs
Date: Mon, 10 Aug 2026 12:11:12 +0000
Message-ID: <551108.patch.6dbabbc19b07@nixpkgs.nixlore.dev>
In-Reply-To: <551108@nixpkgs.nixlore.dev>
References: <551108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551108/commits/6dbabbc19b076d06f31599db6fa6173bd2476024
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/pkg-config-wrapper/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/pkg-config-wrapper/default.nix b/pkgs/build-support/pkg-config-wrapper/default.nix
index c18100df2acc..7ae6b0207c73 100644
--- a/pkgs/build-support/pkg-config-wrapper/default.nix
+++ b/pkgs/build-support/pkg-config-wrapper/default.nix
@@ -180,6 +180,8 @@ stdenv.mkDerivation {
       ;
   };
 
+  __structuredAttrs = true;
+
   meta =
     let
       pkg-config_ = optionalAttrs (pkg-config != null) pkg-config;
