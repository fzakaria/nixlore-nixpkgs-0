From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] iana-etc: enable strictDeps
Date: Fri, 04 Sep 2026 11:58:59 +0000
Message-ID: <559869.patch.11c8783464bc@nixpkgs.nixlore.dev>
In-Reply-To: <559869@nixpkgs.nixlore.dev>
References: <559869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559869/commits/11c8783464bcd2fc3265f0dbc3c8380f03732a2c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ia/iana-etc/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ia/iana-etc/package.nix b/pkgs/by-name/ia/iana-etc/package.nix
index da283674f11c..cb9b3dbe2583 100644
--- a/pkgs/by-name/ia/iana-etc/package.nix
+++ b/pkgs/by-name/ia/iana-etc/package.nix
@@ -14,6 +14,8 @@ stdenvNoCC.mkDerivation rec {
     sha256 = "sha256-BUGhVHvWSdFJdqaoPasLt87lTUFVF2B7X7sfigwrJss=";
   };
 
+  strictDeps = true;
+
   installPhase = ''
     install -D -m0644 -t $out/etc services protocols
   '';
