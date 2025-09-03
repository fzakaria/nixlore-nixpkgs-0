From: "brianmcgillion" <brianmcgillion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cflib: unbreak, relax build dep
Date: Wed, 03 Sep 2025 15:33:21 +0000
Message-ID: <439883.c3249749548@nixpkgs.nixlore.dev>
In-Reply-To: <439883@nixpkgs.nixlore.dev>
References: <439883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439883#issuecomment-3249749548
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
diff --git a/pkgs/by-name/cf/cfclient/package.nix b/pkgs/by-name/cf/cfclient/package.nix
index d744757fe5d5..4645786cb68c 100644
--- a/pkgs/by-name/cf/cfclient/package.nix
+++ b/pkgs/by-name/cf/cfclient/package.nix
@@ -38,6 +38,7 @@ python3Packages.buildPythonApplication rec {
     "numpy"
     "pyqt6"
     "vispy"
+    "pyzmq"
   ];
 
   dependencies = with python3Packages; [
-- 
2.50.1
```

is also needed to get the client to build also.
