From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libipt: enable structuredAttrs
Date: Fri, 23 Oct 2026 11:57:09 +0000
Message-ID: <577816.patch.87e5ac7ef421@nixpkgs.nixlore.dev>
In-Reply-To: <577816@nixpkgs.nixlore.dev>
References: <577816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577816/commits/87e5ac7ef421fd54bd69a247285bec6f00b59778
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libipt/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libipt/package.nix b/pkgs/by-name/li/libipt/package.nix
index 8a1299ed83b6..c662c216cce5 100644
--- a/pkgs/by-name/li/libipt/package.nix
+++ b/pkgs/by-name/li/libipt/package.nix
@@ -26,6 +26,8 @@ stdenv.mkDerivation (finalAttrs: {
     NIX_LDFLAGS = "-lstdthreads";
   };
 
+  __structuredAttrs = true;
+
   meta = {
     changelog = "https://github.com/intel/libipt/releases/tag/v${finalAttrs.version}";
     description = "Intel Processor Trace decoder library";
