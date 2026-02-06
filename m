From: "JohnnyJayJay" <johnny@leftfold.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-container: add --refresh option
Date: Fri, 06 Feb 2026 21:18:13 +0000
Message-ID: <487756.patch.7b4e2f240e48@nixpkgs.nixlore.dev>
In-Reply-To: <487756@nixpkgs.nixlore.dev>
References: <487756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487756/commits/7b4e2f240e48ebbf183aab4192efc83c25e5c5f0
X-GitHub-Login: JohnnyJayJay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixos-container/nixos-container.pl | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ni/nixos-container/nixos-container.pl b/pkgs/by-name/ni/nixos-container/nixos-container.pl
index 3e4d50c903db..c23a90e4f870 100755
--- a/pkgs/by-name/ni/nixos-container/nixos-container.pl
+++ b/pkgs/by-name/ni/nixos-container/nixos-container.pl
@@ -55,6 +55,7 @@ Usage: nixos-container list
          [--config-file <path>]
          [--flake <flakeref>]
          [--nixos-path <path>]
+         [--refresh]
        nixos-container login <container-name>
        nixos-container root-login <container-name>
        nixos-container run <container-name> -- args...
@@ -122,6 +123,7 @@ GetOptions(
     "no-write-lock-file" => \&copyNixFlags0,
     "no-allow-dirty" => \&copyNixFlags0,
     "recreate-lock-file" => \&copyNixFlags0,
+    "refresh" => \&copyNixFlags0,
     ) or exit 1;
 
 push @nixFlags, @nixFlags2;
