From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/15] fixup nixos/doc/manual/development/freeform-modules.section.md
Date: Fri, 09 Oct 2026 09:19:30 +0000
Message-ID: <572067.patch.7588c31efb32@nixpkgs.nixlore.dev>
In-Reply-To: <572067@nixpkgs.nixlore.dev>
References: <572067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572067/commits/7588c31efb32913b8c728870f2e055bd10bbe6e8
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Hensing <roberth@users.noreply.github.com>
---
 nixos/doc/manual/development/freeform-modules.section.md | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/nixos/doc/manual/development/freeform-modules.section.md b/nixos/doc/manual/development/freeform-modules.section.md
index ecc5e8474ba4..53571025354f 100644
--- a/nixos/doc/manual/development/freeform-modules.section.md
+++ b/nixos/doc/manual/development/freeform-modules.section.md
@@ -16,9 +16,7 @@ submodules.
 
 <!-- TODO: Link to more details on the record and submodule types -->
 
-Freeform records can also be used to achieve the same thing, and may be
-preferred in many scenarios due to their improved performance when
-compared to submodules and also the ability to declare "optional" fields.
+A similar result can be achieved with `types.record` with a `wildcardType`. Whereas `submodule` is designed to host logic inside of it, `record` is just a data container, and that lets it implement optional fields.
 
 Freeform records are used by simply passing `freeformType = types.anything`
 to a record type definition.
