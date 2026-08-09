From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/README: explain better why to use a `passthru.updateScript`
Date: Sun, 09 Aug 2026 12:23:13 +0000
Message-ID: <545903.r4891355539@nixpkgs.nixlore.dev>
In-Reply-To: <545903@nixpkgs.nixlore.dev>
References: <545903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545903#pullrequestreview-4891355539
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After self review, I fixed 2 very small issues with the text:

```diff
diff --git c/pkgs/README.md w/pkgs/README.md
index 681a8a0fd9f3..f3a46a4c9ceb 100644
--- c/pkgs/README.md
+++ w/pkgs/README.md
@@ -985,7 +985,7 @@ stdenv.mkDerivation (finalAttrs: {
 
 #### Attribute Set
 
-An `passthru.updateScript` equal to an attribute set, can have several attributes, all used in the following example, and described below.
+A `passthru.updateScript` equal to an attribute set, can have several attributes, all used in the following example, and described below.
 
 ```nix
 {
@@ -1108,6 +1108,8 @@ Used to implement other updaters. `gitUpdater`, `directoryListingUpdater` and mo
 
 Used to update `src` attributes to new Git tags, for fetchers like `fetchgit`, `fetchFromGitHub`, `fetchFromGitLab` and alike. Accepted arguments:
 
+TODO...
+
 #### `unstableGitUpdater`
 
 Similar to `gitUpdater`, but updates the `rev` and `version` attribute per [Nixpkgs versioning conventions](#versioning) to the latest untagged revision.
```
