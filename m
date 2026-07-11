From: "Austin Eschweiler" <8880292+Eschguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] add esch to maintainers
Date: Sat, 11 Jul 2026 00:23:19 +0000
Message-ID: <540553.patch.a0901dd9e78e@nixpkgs.nixlore.dev>
In-Reply-To: <540553@nixpkgs.nixlore.dev>
References: <540553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540553/commits/a0901dd9e78eb0c57fc7d0693f8e81a8e63e07b7
X-GitHub-Login: Eschguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lubelogger/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/lu/lubelogger/package.nix b/pkgs/by-name/lu/lubelogger/package.nix
index 0e4bb439b082..e5854b5ff613 100644
--- a/pkgs/by-name/lu/lubelogger/package.nix
+++ b/pkgs/by-name/lu/lubelogger/package.nix
@@ -40,6 +40,7 @@ buildDotnetModule rec {
     changelog = "https://github.com/hargata/lubelog/releases/tag/v${version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
+      esch      
       lyndeno
     ];
     mainProgram = "CarCareTracker";
