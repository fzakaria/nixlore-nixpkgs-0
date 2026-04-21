From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] searxng: 0-unstable-2026-04-11 -> 0-unstable-2026-05-16
Date: Tue, 21 Apr 2026 08:21:11 +0000
Message-ID: <512020.patch.a4f1f6c0c350@nixpkgs.nixlore.dev>
In-Reply-To: <512020@nixpkgs.nixlore.dev>
References: <512020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512020/commits/a4f1f6c0c35078ed16c417bc13ef287ed395c269
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/searxng/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/searxng/package.nix b/pkgs/by-name/se/searxng/package.nix
index 03830fcc199a..17883d931a48 100644
--- a/pkgs/by-name/se/searxng/package.nix
+++ b/pkgs/by-name/se/searxng/package.nix
@@ -13,14 +13,14 @@ in
 python.pkgs.toPythonModule (
   python.pkgs.buildPythonApplication rec {
     pname = "searxng";
-    version = "0-unstable-2026-04-11";
+    version = "0-unstable-2026-05-16";
     pyproject = true;
 
     src = fetchFromGitHub {
       owner = "searxng";
       repo = "searxng";
-      rev = "9e08a6771f196a2d47803e9fcdc6994fa6457509";
-      hash = "sha256-I9ghd2mWlujfldeh5LXLSSh5X6CsHu5zlzL8JCcREqk=";
+      rev = "dce3bb69bb45519bde01c610e09e45cd42fd896c";
+      hash = "sha256-QU0LyK9avVT67soPDRpjpYAX0oWoC3zl7PnvHk/w8No=";
     };
 
     nativeBuildInputs = with python.pkgs; [ pythonRelaxDepsHook ];
