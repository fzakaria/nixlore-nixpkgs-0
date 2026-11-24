From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] seq-cli: 2026.1.02662 -> 2026.2.02674
Date: Tue, 24 Nov 2026 14:20:19 +0000
Message-ID: <592588.patch.01b1eb4cd6c0@nixpkgs.nixlore.dev>
In-Reply-To: <592588@nixpkgs.nixlore.dev>
References: <592588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592588/commits/01b1eb4cd6c01b75cfc279f6c5b828f632f2f607
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seq-cli/deps.json   | 4 ++--
 pkgs/by-name/se/seq-cli/package.nix | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/se/seq-cli/deps.json b/pkgs/by-name/se/seq-cli/deps.json
index 002e24ab609b..0393a4665f41 100644
--- a/pkgs/by-name/se/seq-cli/deps.json
+++ b/pkgs/by-name/se/seq-cli/deps.json
@@ -136,8 +136,8 @@
   },
   {
     "pname": "Seq.Api",
-    "version": "2026.1.0",
-    "hash": "sha256-jOxgOAGeJgh686/krCSeq8/oYLv58nn5FfxOIWbn6Sc="
+    "version": "2026.2.0",
+    "hash": "sha256-G5cT7mPCKulFcOB4iKC/jyCK+ZpLvR6FWe8YZMkL9K4="
   },
   {
     "pname": "Seq.Apps",
diff --git a/pkgs/by-name/se/seq-cli/package.nix b/pkgs/by-name/se/seq-cli/package.nix
index 216e26e4d19c..416e5e4b2bba 100644
--- a/pkgs/by-name/se/seq-cli/package.nix
+++ b/pkgs/by-name/se/seq-cli/package.nix
@@ -9,13 +9,13 @@
 
 buildDotnetModule (finalAttrs: {
   pname = "seq-cli";
-  version = "2026.1.02662";
+  version = "2026.2.02674";
 
   src = fetchFromGitHub {
     owner = "datalust";
     repo = "seqcli";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-vvcYT1u3+puJVZ/LoxiOpLIsk17bnRB8/ivzCPfPj5U=";
+    hash = "sha256-WTXC4+Fuv8gxgkq1zHWPwSeEzr762IeVbg0HgmsZqrA=";
   };
 
   projectFile = "src/SeqCli/SeqCli.csproj";
