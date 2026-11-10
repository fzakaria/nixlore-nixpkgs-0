From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitcoin-knots: fix SHA256SUMS.asc hash
Date: Tue, 10 Nov 2026 06:28:09 +0000
Message-ID: <585939.patch.d7efe28b4fd3@nixpkgs.nixlore.dev>
In-Reply-To: <585939@nixpkgs.nixlore.dev>
References: <585939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585939/commits/d7efe28b4fd36df4cddaf96b1eea93c93aa0d5c6
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bitcoin-knots/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bi/bitcoin-knots/package.nix b/pkgs/by-name/bi/bitcoin-knots/package.nix
index 26eeabd1da65..57844bceb964 100644
--- a/pkgs/by-name/bi/bitcoin-knots/package.nix
+++ b/pkgs/by-name/bi/bitcoin-knots/package.nix
@@ -96,7 +96,7 @@ stdenv.mkDerivation (finalAttrs: {
 
       signatures = fetchurl {
         url = "https://bitcoinknots.org/files/${majorVersion}.x/${finalAttrs.version}/SHA256SUMS.asc";
-        hash = "sha256-Fxtm+bQbXjCr9aSNcgSq32T1OSyh6Ly/NLXahKnJaE0=";
+        hash = "sha256-ULDiGSMdNXSmS8LXSyUp2QQl+HGWaz3VJ0XWU+up7zg=";
       };
 
       verifyBuilderKeys =
