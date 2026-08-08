From: "barontek" <barontek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-container: forward --show-trace to nix
Date: Sat, 08 Aug 2026 23:04:49 +0000
Message-ID: <550632.patch.86f9de254179@nixpkgs.nixlore.dev>
In-Reply-To: <550632@nixpkgs.nixlore.dev>
References: <550632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550632/commits/86f9de254179dd0d615cac211f5c002dbc949d05
X-GitHub-Login: barontek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixos-container/nixos-container.pl | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ni/nixos-container/nixos-container.pl b/pkgs/by-name/ni/nixos-container/nixos-container.pl
index c23a90e4f870..772b072a841a 100755
--- a/pkgs/by-name/ni/nixos-container/nixos-container.pl
+++ b/pkgs/by-name/ni/nixos-container/nixos-container.pl
@@ -124,6 +124,7 @@ GetOptions(
     "no-allow-dirty" => \&copyNixFlags0,
     "recreate-lock-file" => \&copyNixFlags0,
     "refresh" => \&copyNixFlags0,
+    "show-trace" => \&copyNixFlags0,
     ) or exit 1;
 
 push @nixFlags, @nixFlags2;
