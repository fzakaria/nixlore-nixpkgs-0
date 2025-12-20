From: "William Phetsinorath" <william.phetsinorath@shikanime.studio>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sapling: add shikanime as maintainers
Date: Sat, 20 Dec 2025 16:25:56 +0000
Message-ID: <472742.patch.a47045d6dae2@nixpkgs.nixlore.dev>
In-Reply-To: <472742@nixpkgs.nixlore.dev>
References: <472742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472742/commits/a47045d6dae23a40c962d5b889f1c2bb2235c6de
X-GitHub-Login: shikanime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I haven't received any messages from the maintainers, I would like to take the lead on this package, since I use it daily and it hasn't been updated for at least a year.

Signed-off-by: William Phetsinorath <william.phetsinorath@shikanime.studio>
Change-Id: I3f79614811b654db41ac4d2db4bbf2cc6a6a6964
---
 pkgs/by-name/sa/sapling/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sa/sapling/package.nix b/pkgs/by-name/sa/sapling/package.nix
index b47d8078a512..f483ead7eaee 100644
--- a/pkgs/by-name/sa/sapling/package.nix
+++ b/pkgs/by-name/sa/sapling/package.nix
@@ -190,6 +190,7 @@ python311Packages.buildPythonApplication {
     maintainers = with maintainers; [
       pbar
       thoughtpolice
+      shikanime
     ];
     platforms = platforms.unix;
     mainProgram = "sl";
