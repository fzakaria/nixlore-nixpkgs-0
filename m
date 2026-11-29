From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] webtunnel: enable structuredAttrs
Date: Sun, 29 Nov 2026 23:10:28 +0000
Message-ID: <595278.patch.42591dd65206@nixpkgs.nixlore.dev>
In-Reply-To: <595278@nixpkgs.nixlore.dev>
References: <595278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595278/commits/42591dd65206e50a687dfabaae6a0edfa0c1a03e
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/webtunnel/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/we/webtunnel/package.nix b/pkgs/by-name/we/webtunnel/package.nix
index 294acb86178c..9cee2df0f1a1 100644
--- a/pkgs/by-name/we/webtunnel/package.nix
+++ b/pkgs/by-name/we/webtunnel/package.nix
@@ -8,6 +8,8 @@ buildGoModule (finalAttrs: {
   pname = "webtunnel";
   version = "0.0.7";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitLab {
     domain = "gitlab.torproject.org";
     group = "tpo";
