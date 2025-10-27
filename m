From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] {libtransmission_3,transmission_3{,-gtk,-qt,_noSystemd},torrential}: drop
Date: Mon, 27 Oct 2025 07:24:22 +0000
Message-ID: <456060.c3449851165@nixpkgs.nixlore.dev>
In-Reply-To: <456060@nixpkgs.nixlore.dev>
References: <456060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456060#issuecomment-3449851165
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

treefmt CI error:

```diff
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 6c71d14ee..f93ea0570 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2549,7 +2549,6 @@ mapAliases {
   tkimg = tclPackages.tkimg; # Added 2024-10-02
   tlaplusToolbox = tlaplus-toolbox; # Added 2025-08-21
   todiff = throw "'todiff' was removed due to lack of known users"; # Added 2025-01-25
-  torrential = throw "torrential was removed, as it requires Transmission 3 which was removed"; # Added 2025-10-27
   toil = throw "toil was removed as it was broken and requires obsolete versions of libraries"; # Added 2024-09-22
   tokyo-night-gtk = tokyonight-gtk-theme; # Added 2024-01-28
   tomcat_connectors = apacheHttpdPackages.mod_jk; # Added 2024-06-07
@@ -2557,6 +2556,7 @@ mapAliases {
   tooling-language-server = deputy; # Added 2025-06-22
   tor-browser-bundle-bin = tor-browser; # Added 2023-09-23
   torq = throw "torq has been removed because the project went closed source"; # Added 2024-11-24
+  torrential = throw "torrential was removed, as it requires Transmission 3 which was removed"; # Added 2025-10-27
   torrenttools = throw "torrenttools has been removed due to lack of maintanance upstream"; # Added 2025-04-06
   torzu = throw "torzu has been removed from nixpkgs, as it is subject to a DMCA takedown"; # Added 2025-05-12
   tracker = lib.warnOnInstantiate "tracker has been renamed to tinysparql" tinysparql; # Added 2024-09-30
```
