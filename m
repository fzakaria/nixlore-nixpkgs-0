From: "Emery Hemingway" <emery@slow.janky.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildNimPackage: document the requiredNimVersion flag
Date: Sun, 31 Aug 2025 12:04:05 +0000
Message-ID: <438871.patch.8d03430e24a1@nixpkgs.nixlore.dev>
In-Reply-To: <438871@nixpkgs.nixlore.dev>
References: <438871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438871/commits/8d03430e24a1ed49951c40216c77e3082b1934a5
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/nim.section.md | 1 +
 1 file changed, 1 insertion(+)

diff --git a/doc/languages-frameworks/nim.section.md b/doc/languages-frameworks/nim.section.md
index 465aa9cdf16c..ac0269308c4b 100644
--- a/doc/languages-frameworks/nim.section.md
+++ b/doc/languages-frameworks/nim.section.md
@@ -44,6 +44,7 @@ The following parameters are specific to `buildNimPackage`:
 * `nimFlags ? []`: A list of command line arguments to pass to the Nim compiler.
   Use this to specify defines with arguments in the form of `-d:${name}=${value}`.
 * `nimDoc` ? false`: Build and install HTML documentation.
+* `requiredNimVersion ? 2`: Nim compiler version, either 1 or 2.
 
 ### Lockfiles {#nim-lockfiles}
 Nim lockfiles are created with the `nim_lk` utility.
