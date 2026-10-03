From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aurral: 2.9.1 -> 2.10.0
Date: Sat, 03 Oct 2026 01:16:06 +0000
Message-ID: <566932.rc4171070622@nixpkgs.nixlore.dev>
In-Reply-To: <566932.rc4108384123@nixpkgs.nixlore.dev>
References: <566932@nixpkgs.nixlore.dev> <566932.rc4108384123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566932#discussion_r4171070622
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/aurral/package.json.patch b/pkgs/by-name/au/aurral/package.json.patch
> @@ -7,7 +7,7 @@ index 5e1328e5..0f289597 100644
>     "private": true,
>     "type": "module",
>  -  "engines": {
> --    "node": "22.23.x"
> +-    "node": "26.8.x"

```diff
diff --git a/package.json b/package.json
index 5e1328e5..5aad07ce 100644
--- a/package.json
+++ b/package.json
@@ -4,9 +4,10 @@
   "description": "Aurral artist request manager",
   "private": true,
   "type": "module",
   "engines": {
-    "node": "26.8.x"
+    "node": "26.x"
   },
+  "files": ["backend/*", "frontend/dist/*", "lib/*"],
   "workspaces": [
     "backend",
     "frontend"
```

This builds for me. Again, I ask to share the actual failure log (the snippet you posted before is a generic error and does not include enough context to understand what failed) and the exact patch that you tried.
