From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mastodon-archive: 1.4.8 -> 1.4.9
Date: Tue, 10 Nov 2026 07:40:52 +0000
Message-ID: <585972.patch.0eadf7014d5c@nixpkgs.nixlore.dev>
In-Reply-To: <585972@nixpkgs.nixlore.dev>
References: <585972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585972/commits/0eadf7014d5cf385de4904f8524c1fc911e232a9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mastodon-archive/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mastodon-archive/package.nix b/pkgs/by-name/ma/mastodon-archive/package.nix
index 9f4597a5272b..396e4ffe53d6 100644
--- a/pkgs/by-name/ma/mastodon-archive/package.nix
+++ b/pkgs/by-name/ma/mastodon-archive/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "mastodon-archive";
-  version = "1.4.8";
+  version = "1.4.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kensanata";
     repo = "mastodon-archive";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-yz17ddcA0U9fq1aDlPmD3OkNL6Epzdp9C7L+31yNLBc=";
+    hash = "sha256-dfJzS3p3JZVASrqH+OMdXJsXKGaK9Uoinbum9XZF8as=";
   };
 
   build-system = with python3.pkgs; [
