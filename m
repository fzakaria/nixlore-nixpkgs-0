From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nv-codec-headers: enable strictDeps, __structuredAttrs
Date: Mon, 28 Sep 2026 14:48:10 +0000
Message-ID: <567895.patch.2b2dd7c33ab6@nixpkgs.nixlore.dev>
In-Reply-To: <567895@nixpkgs.nixlore.dev>
References: <567895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567895/commits/2b2dd7c33ab6aab284bfa5681190a58704474c6f
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/nv/nv-codec-headers/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/nv/nv-codec-headers/package.nix b/pkgs/by-name/nv/nv-codec-headers/package.nix
index 5aaad8a20871..b1ae8cf85eb5 100644
--- a/pkgs/by-name/nv/nv-codec-headers/package.nix
+++ b/pkgs/by-name/nv/nv-codec-headers/package.nix
@@ -21,6 +21,9 @@ in
 stdenvNoCC.mkDerivation {
   inherit (pick) pname version src;
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   makeFlags = [
     "PREFIX=$(out)"
   ];
