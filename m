From: "Oliver Kopp" <kopp.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] authpass: enable strictDeps
Date: Tue, 28 Jul 2026 13:19:26 +0000
Message-ID: <546687.patch.4d139e46f0ec@nixpkgs.nixlore.dev>
In-Reply-To: <546687@nixpkgs.nixlore.dev>
References: <546687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546687/commits/4d139e46f0ecba86443f71641a9173bac3d23f48
X-GitHub-Login: koppor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Required for new by-name packages (NPV-164).

Assisted-by: Claude Code (Claude Fable 5, model claude-fable-5)
---
 pkgs/by-name/au/authpass/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/au/authpass/package.nix b/pkgs/by-name/au/authpass/package.nix
index 794b98f46a94..d843e1c70be3 100644
--- a/pkgs/by-name/au/authpass/package.nix
+++ b/pkgs/by-name/au/authpass/package.nix
@@ -96,6 +96,7 @@ flutter344.buildFlutterApplication (
     ];
 
     __structuredAttrs = true;
+    strictDeps = true;
 
     # buildDartApplication passes the pubspec lock via passAsFile, which Nix
     # ignores under structured attrs, leaving $pubspecLockFilePath empty.
