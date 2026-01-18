From: "Arian van Putten" <arian@arianvp.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/doc: add hcl1 format
Date: Sun, 18 Jan 2026 22:25:45 +0000
Message-ID: <481447.patch.7553fce9f75e@nixpkgs.nixlore.dev>
In-Reply-To: <481447@nixpkgs.nixlore.dev>
References: <481447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481447/commits/7553fce9f75e0304c60ca449146a3395235c15f6
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/development/settings-options.section.md | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/nixos/doc/manual/development/settings-options.section.md b/nixos/doc/manual/development/settings-options.section.md
index 424613abbb77..f3257a56d71b 100644
--- a/nixos/doc/manual/development/settings-options.section.md
+++ b/nixos/doc/manual/development/settings-options.section.md
@@ -207,6 +207,14 @@ have a predefined type and string generator already declared under
       you will want to either use an alternative validator
       or set `doCheck = false` in the format options.
 
+`pkgs.formats.hcl1` { }
+
+:   A function taking an empty attribute set (for future extensibility)
+    and returning a set with HCL1 JSON-specific attributes `type` and
+    `generate` as specified [below](#pkgs-formats-result). The output
+    is JSON formatted according to HCL1's canonical representation,
+    where nested attribute sets are wrapped in arrays.
+
 `pkgs.formats.libconfig` { *`generator`* ? `<derivation>`, *`validator`* ? `<derivation>` }
 
 :  A function taking an attribute set with values
