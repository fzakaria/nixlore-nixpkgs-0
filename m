From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] team-list: Leave minimal-bootstrap team
Date: Mon, 27 Jul 2026 16:13:46 +0000
Message-ID: <546348.patch.bba659676382@nixpkgs.nixlore.dev>
In-Reply-To: <546348@nixpkgs.nixlore.dev>
References: <546348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546348/commits/bba6596763820b2ec4edfefd4721ad586fc3af9d
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I need to reduce the amount of notifs I get.
---
 maintainers/team-list.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 0cec2e3f5fda..07718e27e453 100644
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
