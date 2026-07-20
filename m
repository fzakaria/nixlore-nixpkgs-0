From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] vigra: specify outputs
Date: Mon, 20 Jul 2026 17:00:45 +0000
Message-ID: <543907.patch.ce21b8916de6@nixpkgs.nixlore.dev>
In-Reply-To: <543907@nixpkgs.nixlore.dev>
References: <543907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543907/commits/ce21b8916de6a956226ac8a6e455d09ee7754a68
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vigra/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/vi/vigra/package.nix b/pkgs/by-name/vi/vigra/package.nix
index c095fbf53c01..f5bc2068aa20 100644
--- a/pkgs/by-name/vi/vigra/package.nix
+++ b/pkgs/by-name/vi/vigra/package.nix
@@ -24,6 +24,8 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "vigra";
   version = "1.12.3";
 
+  outputs = [ "out" ];
+
   src = fetchFromGitHub {
     owner = "ukoethe";
     repo = "vigra";
