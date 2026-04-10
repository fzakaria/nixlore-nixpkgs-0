From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/documentation/modular-services: document that services should be added to modular-services.nix modular docs
Date: Fri, 10 Apr 2026 10:48:13 +0000
Message-ID: <508577.patch.c06e27769046@nixpkgs.nixlore.dev>
In-Reply-To: <508577@nixpkgs.nixlore.dev>
References: <508577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508577/commits/c06e27769046c99d2e5119058f1b3c234d346633
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/README-modular-services.md | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/README-modular-services.md b/nixos/README-modular-services.md
index 588ccaf6d1f7..82a398f504b4 100644
--- a/nixos/README-modular-services.md
+++ b/nixos/README-modular-services.md
@@ -35,6 +35,7 @@ When reviewing a modular service, you should check the following. Details and ra
 - [ ] `_class = "service"`
 - [ ] Modular services provided through `passthru.services` must override the default of the package option using `finalAttrs.finalPackage`
 - [ ] Is the modular services infrastructure sufficient for this service? If one or more features are not covered, comment in https://github.com/NixOS/nixpkgs/issues/428084
+- [ ] Has been added to `nixos/modules/misc/documentation/modular-services.nix`
 ```
 
 ## Details
