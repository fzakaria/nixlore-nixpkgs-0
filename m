From: "EntranceJew" <EntranceJew@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/by-name/pl/plasma-applet-resources-monitor/package.nix
Date: Mon, 15 Sep 2025 04:33:27 +0000
Message-ID: <443059.patch.b48ae6214252@nixpkgs.nixlore.dev>
In-Reply-To: <443059@nixpkgs.nixlore.dev>
References: <443059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443059/commits/b48ae6214252601be3fbb2827a225fa878629557
X-GitHub-Login: EntranceJew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the settings for the mandatory especially the settings upstairs

Co-authored-by: Arne Keller <arne.keller@posteo.de>
---
 pkgs/by-name/pl/plasma-applet-resources-monitor/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/pl/plasma-applet-resources-monitor/package.nix b/pkgs/by-name/pl/plasma-applet-resources-monitor/package.nix
index e094b32219ee..96cb8fd2489e 100644
--- a/pkgs/by-name/pl/plasma-applet-resources-monitor/package.nix
+++ b/pkgs/by-name/pl/plasma-applet-resources-monitor/package.nix
@@ -10,6 +10,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "plasma-applet-resources-monitor";
   version = "3.1.1";
 
+ __structuredAttrs = true;
+ strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "orblazer";
     repo = "plasma-applet-resources-monitor";
