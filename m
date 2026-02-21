From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] mailmanPackages.python3.pkgs.django: 4.2.28 -> 5.2.9
Date: Sat, 21 Feb 2026 15:28:26 +0000
Message-ID: <492807.patch.1c4fb7aa84e5@nixpkgs.nixlore.dev>
In-Reply-To: <492807@nixpkgs.nixlore.dev>
References: <492807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492807/commits/1c4fb7aa84e5dd863171e2953ca3e7ed32402931
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The mailman NixOS test is passing with 5.2 now.

Link: https://github.com/NixOS/nixpkgs/issues/490868
---
 pkgs/servers/mail/mailman/python.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/servers/mail/mailman/python.nix b/pkgs/servers/mail/mailman/python.nix
index c8fd7159f717..9a1b7b094413 100644
--- a/pkgs/servers/mail/mailman/python.nix
+++ b/pkgs/servers/mail/mailman/python.nix
@@ -26,8 +26,7 @@ lib.fix (
             [1] 72a14ea563a3f5bf85db659349a533fe75a8b0ce
             [2] f931bc81d63f5cfda55ac73d754c87b3fd63b291
           */
-          # https://gitlab.com/mailman/hyperkitty/-/merge_requests/681
-          django = super.django_4;
+          django = super.django_5;
 
           django-allauth = super.django-allauth.overrideAttrs (
             new:
