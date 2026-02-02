From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prevo: set pname
Date: Mon, 02 Feb 2026 19:49:49 +0000
Message-ID: <486366.patch.49e8e30eaf6e@nixpkgs.nixlore.dev>
In-Reply-To: <486366@nixpkgs.nixlore.dev>
References: <486366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486366/commits/49e8e30eaf6e99a1540117e418a140a0c6cf0f35
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prevo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/prevo/package.nix b/pkgs/by-name/pr/prevo/package.nix
index 0c04592008e5..b8da0bff10ca 100644
--- a/pkgs/by-name/pr/prevo/package.nix
+++ b/pkgs/by-name/pr/prevo/package.nix
@@ -7,8 +7,8 @@
   makeWrapper,
 }:
 
-symlinkJoin rec {
-  name = "prevo-${version}";
+symlinkJoin {
+  pname = "prevo";
   inherit (prevo-tools) version;
 
   paths = [ prevo-tools ];
