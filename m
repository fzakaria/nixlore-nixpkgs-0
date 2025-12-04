From: "Aliaksandr" <41731334+qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Update pkgs/by-name/ba/bashInteractiveFHS/package.nix
Date: Thu, 04 Dec 2025 00:18:15 +0000
Message-ID: <467654.patch.68897d171408@nixpkgs.nixlore.dev>
In-Reply-To: <467654@nixpkgs.nixlore.dev>
References: <467654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467654/commits/68897d1714083f81f84d14e2843a2c6a0e20059e
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Copilot <175728472+Copilot@users.noreply.github.com>
---
 pkgs/by-name/ba/bashInteractiveFHS/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/ba/bashInteractiveFHS/package.nix b/pkgs/by-name/ba/bashInteractiveFHS/package.nix
index e0d0308db7db..2c491e12869f 100644
--- a/pkgs/by-name/ba/bashInteractiveFHS/package.nix
+++ b/pkgs/by-name/ba/bashInteractiveFHS/package.nix
@@ -1,5 +1,2 @@
 { bashFHS }:
-let
-  bashInteractiveFHS = bashFHS;
-in
-bashInteractiveFHS
+bashFHS
