From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] .github/labeler.yml: update steam paths
Date: Sun, 29 Nov 2026 21:40:55 +0000
Message-ID: <595241.patch.891e4507194d@nixpkgs.nixlore.dev>
In-Reply-To: <595241@nixpkgs.nixlore.dev>
References: <595241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595241/commits/891e4507194ddc400f16ed010b32e4204113b1a1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit a6fe3a7be56b436785486179b121f3ab7ce66147)
---
 .github/labeler.yml | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/.github/labeler.yml b/.github/labeler.yml
index 51a10a54daac..b204093ab6dc 100644
--- a/.github/labeler.yml
+++ b/.github/labeler.yml
@@ -497,7 +497,9 @@
   - any:
       - changed-files:
           - any-glob-to-any-file:
-              - pkgs/games/steam/**/*
+              - pkgs/by-name/st/steam/**/*
+              - pkgs/by-name/st/steam-unwrapped/**/*
+              - pkgs/by-name/st/steamcmd/**/*
 
 "6.topic: systemd":
   - any:
