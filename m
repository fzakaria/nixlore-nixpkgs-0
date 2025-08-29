From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] slack: add prince213 to maintainers
Date: Fri, 29 Aug 2025 12:34:03 +0000
Message-ID: <438246.patch.f19395ed10d2@nixpkgs.nixlore.dev>
In-Reply-To: <438246@nixpkgs.nixlore.dev>
References: <438246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438246/commits/f19395ed10d2dca99fd945676e60e06fd0a2f371
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
