From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] slack: add prince213 to maintainers
Date: Tue, 09 Sep 2025 12:18:38 +0000
Message-ID: <441448.patch.b962f24c1a98@nixpkgs.nixlore.dev>
In-Reply-To: <441448@nixpkgs.nixlore.dev>
References: <441448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441448/commits/b962f24c1a98265dd1f8ea7e80ed81641a76fb2a
X-GitHub-Login: timothyklim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f19395ed10d2dca99fd945676e60e06fd0a2f371)
---
 pkgs/by-name/sl/slack/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sl/slack/package.nix b/pkgs/by-name/sl/slack/package.nix
index 6259f4dfee21..595a5f809420 100644
--- a/pkgs/by-name/sl/slack/package.nix
+++ b/pkgs/by-name/sl/slack/package.nix
@@ -91,6 +91,7 @@ let
     license = licenses.unfree;
     maintainers = with maintainers; [
       mmahut
+      prince213
       teutat3s
     ];
     platforms = [
