From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] team-list: Leave minimal-bootstrap team
Date: Tue, 28 Jul 2026 21:30:53 +0000
Message-ID: <546832.patch.9353cb0cd6c6@nixpkgs.nixlore.dev>
In-Reply-To: <546832@nixpkgs.nixlore.dev>
References: <546832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546832/commits/9353cb0cd6c6649cdda125b5e23e1a33498c7917
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I need to reduce the amount of notifs I get.

(cherry picked from commit bba6596763820b2ec4edfefd4721ad586fc3af9d)
---
 maintainers/team-list.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 0e76eddde484..28ba9a00dca2 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -519,7 +519,6 @@ with lib.maintainers;
     members = [
       alejandrosame
       aleksi
-      artturin
       emilytrau
       ericson2314
       jk
