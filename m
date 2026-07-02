From: "andrew-isakov" <andrew-isakov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citrix-workspace: 26.04.0.73 -> 26.04.0.105
Date: Thu, 02 Jul 2026 03:51:50 +0000
Message-ID: <534861.c4862031620@nixpkgs.nixlore.dev>
In-Reply-To: <534861@nixpkgs.nixlore.dev>
References: <534861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534861#issuecomment-4862031620
X-GitHub-Login: andrew-isakov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@khaneliman 
```bash
nix-prefetch-url file://$PWD/linuxx64-26.04.0.105.tar.gz
path is '/nix/store/cjdb7vdi1wvkkal5m2a1qj3qi0ygpyhs-linuxx64-26.04.0.105.tar.gz'
1aqqi0slms2qyq7qh4zgaj24896s9al1rvy1avsj6clv40v71v5g
```
next
```diff
diff --git a/pkgs/by-name/ci/citrix-workspace/package.nix b/pkgs/by-name/ci/citrix-workspace/package.nix
index 79155f5fe206..e46117bf356f 100644
--- a/pkgs/by-name/ci/citrix-workspace/package.nix
+++ b/pkgs/by-name/ci/citrix-workspace/package.nix
@@ -122,7 +122,7 @@ stdenv.mkDerivation rec {

   src = requireFile rec {
     name = "linuxx64-${version}.tar.gz";
-    sha256 = "1kl6b1ldjd9gb6cmvhxf6ggvc3amq1kz0qwjlb1fp6dxx0pivwm8";
+    sha256 = "1aqqi0slms2qyq7qh4zgaj24896s9al1rvy1avsj6clv40v71v5g";

     message = ''
       In order to use Citrix Workspace, you need to comply with the Citrix EULA and download
```
but
[build.log](https://github.com/user-attachments/files/29581285/build.log)
