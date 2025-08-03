From: "ShalokShalom" <shalokshalom@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] Fix broken link
Date: Sun, 03 Aug 2025 13:21:24 +0000
Message-ID: <430636.patch.6a32719d0758@nixpkgs.nixlore.dev>
In-Reply-To: <430636@nixpkgs.nixlore.dev>
References: <430636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430636/commits/6a32719d0758d12505b7574eb6593991bdbb885b
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably happened due to copy/paste mistake or something
---
 .../src/branding/kaos_branding/branding.desc                    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/kaos_branding/branding.desc b/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/kaos_branding/branding.desc
index 818f3217633a..7688a77b955b 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/kaos_branding/branding.desc
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/kaos_branding/branding.desc
@@ -15,7 +15,7 @@ strings:
     bootloaderEntryName: KaOS
     productUrl:          https://kaosx.us/
     supportUrl:          https://kaosx.us/docs/
-    knownIssuesUrl:      https://kaosx.us/pages/download/#known-issues-a-idknownissuesa
+    knownIssuesUrl:      https://kaosx.us/pages/download/#known-issues
     releaseNotesUrl:     https://kaosx.us/pages/release_notes
 
 images:
