From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ip2asn: modernize
Date: Sun, 26 Jul 2026 21:26:22 +0000
Message-ID: <546071.patch.8acbd08701d9@nixpkgs.nixlore.dev>
In-Reply-To: <546071@nixpkgs.nixlore.dev>
References: <546071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546071/commits/8acbd08701d9b0940ec373c54c1ab3ce76b939ac
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ip/ip2asn/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ip/ip2asn/package.nix b/pkgs/by-name/ip/ip2asn/package.nix
index cac2fd031c1e..12a35bda0227 100644
--- a/pkgs/by-name/ip/ip2asn/package.nix
+++ b/pkgs/by-name/ip/ip2asn/package.nix
@@ -12,6 +12,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ip2asn";
   version = "0.1.2";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "x123";
     repo = "ip2asn";
