From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .github/labeler-no-sync: backport changes to github-teams
Date: Tue, 28 Oct 2025 11:14:21 +0000
Message-ID: <456426.patch.0ace36a3da10@nixpkgs.nixlore.dev>
In-Reply-To: <456426@nixpkgs.nixlore.dev>
References: <456426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456426/commits/0ace36a3da1013402226f52d59cac23dff81c67a
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes to this auto-generated file need to be backported automatically,
to keep maintainer pings for teams functional on stable branches.
---
 .github/labeler-no-sync.yml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/.github/labeler-no-sync.yml b/.github/labeler-no-sync.yml
index 65d54e81a0b2..69249f6ac27d 100644
--- a/.github/labeler-no-sync.yml
+++ b/.github/labeler-no-sync.yml
@@ -29,5 +29,6 @@
               - .github/actions/*
               - .github/workflows/*
               - ci/**/*.*
+              - maintainers/github-teams.json
 
 # keep-sorted end
