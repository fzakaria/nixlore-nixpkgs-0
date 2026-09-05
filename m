From: "jam1garner" <jam1garner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wheelwizard: 2.4.11 -> 2.5.1
Date: Sat, 05 Sep 2026 00:48:34 +0000
Message-ID: <557011.c5548183022@nixpkgs.nixlore.dev>
In-Reply-To: <557011@nixpkgs.nixlore.dev>
References: <557011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557011#issuecomment-5548183022
X-GitHub-Login: jam1garner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patch to update this PR to 2.5.3 (assuming nuget deps don't need to be updated--tested this and it was working, but I also am uncertain where the choice of pinned versions come from so I didn't touch this)
```patch
From b30a4c0ed47b1f2f3a8b4ff06478c58172118985 Mon Sep 17 00:00:00 2001
From: jam1garner <jam@jam1.re>
Date: Fri, 4 Sep 2026 20:42:52 -0400
Subject: [PATCH] wheelwizard: 2.5.1->2.5.3

---
 pkgs/by-name/wh/wheelwizard/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wh/wheelwizard/package.nix b/pkgs/by-name/wh/wheelwizard/package.nix
index 42da863a65f0..1a59fcdf0032 100644
--- a/pkgs/by-name/wh/wheelwizard/package.nix
+++ b/pkgs/by-name/wh/wheelwizard/package.nix
@@ -12,13 +12,13 @@
 }:
 buildDotnetModule (finalAttrs: {
   pname = "wheelwizard";
-  version = "2.5.1";
+  version = "2.5.3";
 
   src = fetchFromGitHub {
     owner = "TeamWheelWizard";
     repo = "WheelWizard";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lLGtzdE5MFfwwlGm5eA+MKYiY9oQhohtiVTqtmglols=";
+    hash = "sha256-r8H2UCsasYTZ4sChzHbgFDKmccQEnYkA8WfR+UmLzrM=";
   };
   postPatch = ''
     rm .config/dotnet-tools.json
-- 
2.54.0


```
[0001-wheelwizard-2.5.1-2.5.3.patch](https://github.com/user-attachments/files/31855544/0001-wheelwizard-2.5.1-2.5.3.patch)
