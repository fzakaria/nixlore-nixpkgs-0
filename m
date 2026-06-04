From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] picocrypt-ng: 2.09 -> 2.10
Date: Thu, 04 Jun 2026 04:32:59 +0000
Message-ID: <526924.c4618972718@nixpkgs.nixlore.dev>
In-Reply-To: <526924@nixpkgs.nixlore.dev>
References: <526924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526924#issuecomment-4618972718
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for future reference: it seems the upstream repo has a rewritten git history. i checked the 2.09 release vs. the corresponding (same title/date) commit in the 2.10 and this is the diff:
```
diff --git a/dist/windows/installer.nsi b/dist/windows/installer.nsi
index 5dd90b5..6174361 100644
--- a/dist/windows/installer.nsi
+++ b/dist/windows/installer.nsi
@@ -3,7 +3,7 @@
 ; Build:   makensis -WX -V4 -DVERSION=<version> dist/windows/installer.nsi
 ; Output:  dist/windows/Picocrypt-NG-Setup.exe (per OutFile, written adjacent to this script)
 ;
-; Decision references:
+; Decision references (see .planning/phases/04-windows-nsis-installer/04-CONTEXT.md):
 ;   D-01 canonical location           D-21 six-key registry layout
 ;   D-03 -DVERSION CI inject point    D-22 RegisteredApplications/Capabilities
 ;   D-05 -WX -V4 strict mode          D-23 Add/Remove Programs entry
 ```
This is just a comment. Seems like unintentional and harmless git history rewrite and not like malicious intent.
