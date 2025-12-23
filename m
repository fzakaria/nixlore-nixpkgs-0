From: "Varun Narravula" <varun@snare.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fosrl-olm: add water-sucks to maintainers
Date: Tue, 23 Dec 2025 22:32:31 +0000
Message-ID: <473693.patch.19337832c62d@nixpkgs.nixlore.dev>
In-Reply-To: <473693@nixpkgs.nixlore.dev>
References: <473693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473693/commits/19337832c62d9cde49840a3e392859f401e60f0e
X-GitHub-Login: water-sucks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/fosrl-olm/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fo/fosrl-olm/package.nix b/pkgs/by-name/fo/fosrl-olm/package.nix
index 5bf3a2eb27ca..7eb6a0886411 100644
--- a/pkgs/by-name/fo/fosrl-olm/package.nix
+++ b/pkgs/by-name/fo/fosrl-olm/package.nix
@@ -32,6 +32,7 @@ buildGoModule rec {
     maintainers = with lib.maintainers; [
       jackr
       sigmasquadron
+      water-sucks
     ];
     mainProgram = "olm";
   };
