From: "Kayque Pereira" <114672278+kaypes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] logisim-ita: enable strictDeps and structured attributes
Date: Sat, 05 Dec 2026 16:37:05 +0000
Message-ID: <598009.patch.3bdc6a2a7e49@nixpkgs.nixlore.dev>
In-Reply-To: <598009@nixpkgs.nixlore.dev>
References: <598009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598009/commits/3bdc6a2a7e49befc5c87edece90c1705aca43be4
X-GitHub-Login: kaypes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/logisim-ita/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/lo/logisim-ita/package.nix b/pkgs/by-name/lo/logisim-ita/package.nix
index b48b003cbc9a..3e5da8159bd3 100644
--- a/pkgs/by-name/lo/logisim-ita/package.nix
+++ b/pkgs/by-name/lo/logisim-ita/package.nix
@@ -14,6 +14,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "logisim-ita";
   version = "2.16.2.2";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchurl {
     url = "https://github.com/Logisim-Ita/Logisim/releases/download/v${finalAttrs.version}/Logisim-ITA.jar";
     hash = "sha256-nrGq5eh88Mbkr4Rd3gBiQzjG3OJdlFtkgsrQF6psuzQ=";
