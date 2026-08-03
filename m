From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] doc: expand `makeSetupHook` attributes into a definition list
Date: Mon, 03 Aug 2026 07:57:15 +0000
Message-ID: <548713.patch.49ca43ff4b06@nixpkgs.nixlore.dev>
In-Reply-To: <548713@nixpkgs.nixlore.dev>
References: <548713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548713/commits/49ca43ff4b065e822fa8fb238e2d3d31829e23aa
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../special/makesetuphook.section.md          | 34 +++++++++++++++----
 1 file changed, 27 insertions(+), 7 deletions(-)

diff --git a/doc/build-helpers/special/makesetuphook.section.md b/doc/build-helpers/special/makesetuphook.section.md
index 8b4d8b36c583..fdc20841091a 100644
--- a/doc/build-helpers/special/makesetuphook.section.md
+++ b/doc/build-helpers/special/makesetuphook.section.md
@@ -51,10 +51,30 @@ pkgs.makeSetupHook
 
 ## Attributes {#sec-pkgs.makeSetupHook-attributes}
 
-* `name` Set the name of the hook.
-* `propagatedBuildInputs` Runtime dependencies (such as binaries) of the hook.
-* `depsTargetTargetPropagated` Non-binary dependencies.
-* `meta`
-* `passthru`
-* `substitutions` Mapping of key to substitution value. Each `@key@` in the script is replaced by the corresponding value.
-* `__structuredAttrs` Whether to enable `__structuredAttrs` for the hook derivation itself (not for its consumers, which are unaffected either way).
+`name`
+
+: Set the name of the hook.
+
+`propagatedBuildInputs`
+
+: Runtime dependencies (such as binaries) of the hook.
+
+`depsTargetTargetPropagated`
+
+: Non-binary dependencies.
+
+`meta`
+
+: Package metadata, see [](#chap-meta).
+
+`passthru`
+
+: Extra attributes, see [](#chap-passthru).
+
+`substitutions`
+
+: Mapping of key to substitution value. Each `@key@` in the script is replaced by the corresponding value.
+
+`__structuredAttrs`
+
+: Whether to enable `__structuredAttrs` for the hook derivation itself (not for its consumers, which are unaffected either way).
