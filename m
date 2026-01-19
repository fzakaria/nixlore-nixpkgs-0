From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] stalwart(-mail): formatting
Date: Mon, 19 Jan 2026 22:15:41 +0000
Message-ID: <481776.patch.ad2c68f3cb8a@nixpkgs.nixlore.dev>
In-Reply-To: <481776@nixpkgs.nixlore.dev>
References: <481776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481776/commits/ad2c68f3cb8a2dd3bb62c366086e06691312a567
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* ran `nix-shell --run treefmt`

Related to: NixOS/nixpkgs#473375
---
 nixos/modules/services/mail/stalwart.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/nixos/modules/services/mail/stalwart.nix b/nixos/modules/services/mail/stalwart.nix
index ed911f022f60..5d1263bd794d 100644
--- a/nixos/modules/services/mail/stalwart.nix
+++ b/nixos/modules/services/mail/stalwart.nix
@@ -24,10 +24,7 @@ in
   imports = [
     # since 0.12.0 (2025-05-26) release, upstream re-branded project to 'stalwart' due to inclusion of collaboration features (CalDAV, CardDAV, and WebDAV)
     #  https://github.com/stalwartlabs/stalwart/releases/tag/v0.12.0
-    (lib.mkRenamedOptionModule
-      [ "services" "stalwart-mail" ]
-      [ "services" "stalwart" ]
-    )
+    (lib.mkRenamedOptionModule [ "services" "stalwart-mail" ] [ "services" "stalwart" ])
   ];
   options.services.stalwart = {
     enable = lib.mkEnableOption "the all-in-one collaboration and mail server, Stalwart";
