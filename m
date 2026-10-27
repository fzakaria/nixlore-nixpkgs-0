From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goreleaser: enable structuredAttrs
Date: Tue, 27 Oct 2026 00:48:51 +0000
Message-ID: <579467.patch.fccc3a392fd8@nixpkgs.nixlore.dev>
In-Reply-To: <579467@nixpkgs.nixlore.dev>
References: <579467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579467/commits/fccc3a392fd88a11b6b490610b6e2cf89fec4171
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goreleaser/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/go/goreleaser/package.nix b/pkgs/by-name/go/goreleaser/package.nix
index 0f9cf1670511..72907ef718bf 100644
--- a/pkgs/by-name/go/goreleaser/package.nix
+++ b/pkgs/by-name/go/goreleaser/package.nix
@@ -12,6 +12,8 @@ buildGo126Module (finalAttrs: {
   pname = "goreleaser";
   version = "2.17.1";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "goreleaser";
     repo = "goreleaser";
