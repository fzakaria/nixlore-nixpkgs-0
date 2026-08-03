From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mumble: Remove lilacious as maintainer
Date: Mon, 03 Aug 2026 05:10:30 +0000
Message-ID: <548680.patch.988ed09f62cb@nixpkgs.nixlore.dev>
In-Reply-To: <548680@nixpkgs.nixlore.dev>
References: <548680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548680/commits/988ed09f62cb76a80b811f02098c3877c45e9b4d
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't receive feedback on pull requests for quite a while from
lilacious, so I assume there is not interest in maintenance anymore.

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/applications/networking/mumble/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/networking/mumble/default.nix b/pkgs/applications/networking/mumble/default.nix
index 4b35a7438f79..76c12023ef01 100644
--- a/pkgs/applications/networking/mumble/default.nix
+++ b/pkgs/applications/networking/mumble/default.nix
@@ -95,7 +95,6 @@ let
           maintainers = with lib.maintainers; [
             felixsinger
             hax404
-            lilacious
           ];
           platforms = lib.platforms.linux ++ (overrides.platforms or [ ]);
         };
