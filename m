From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] telepresence2: enable structuredAttrs
Date: Fri, 30 Oct 2026 11:18:41 +0000
Message-ID: <580937.patch.869a3f78efca@nixpkgs.nixlore.dev>
In-Reply-To: <580937@nixpkgs.nixlore.dev>
References: <580937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580937/commits/869a3f78efca57a41467a25c4cf42c24bd4419e5
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/telepresence2/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/te/telepresence2/package.nix b/pkgs/by-name/te/telepresence2/package.nix
index 3358111bb24c..ef249c7a4088 100644
--- a/pkgs/by-name/te/telepresence2/package.nix
+++ b/pkgs/by-name/te/telepresence2/package.nix
@@ -24,6 +24,8 @@ buildGoModule rec {
   pname = "telepresence2";
   version = "2.31.2";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "telepresenceio";
     repo = "telepresence";
