From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/48] fastd-exporter: remove redundant strictDeps
Date: Thu, 08 Oct 2026 18:33:13 +0000
Message-ID: <571819.patch.566933c0027f@nixpkgs.nixlore.dev>
In-Reply-To: <571819@nixpkgs.nixlore.dev>
References: <571819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571819/commits/566933c0027f9005a3b29736827f42b530163426
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fastd-exporter/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/fa/fastd-exporter/package.nix b/pkgs/by-name/fa/fastd-exporter/package.nix
index 1811326b1580..7784e86dc0d4 100644
--- a/pkgs/by-name/fa/fastd-exporter/package.nix
+++ b/pkgs/by-name/fa/fastd-exporter/package.nix
@@ -8,7 +8,6 @@ buildGoModule {
   pname = "fastd-exporter";
   version = "0-unstable-2024-04-09";
 
-  strictDeps = true;
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
