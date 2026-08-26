From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups: add `doc` output
Date: Wed, 26 Aug 2026 05:59:27 +0000
Message-ID: <530544.c5421247073@nixpkgs.nixlore.dev>
In-Reply-To: <530544@nixpkgs.nixlore.dev>
References: <530544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530544#issuecomment-5421247073
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried
```diff
--- a/nixos/modules/services/printing/cupsd.nix
+++ b/nixos/modules/services/printing/cupsd.nix
@@ -80 +80 @@ let
-    DocumentRoot ${cups.out}/share/doc/cups
+    DocumentRoot ${cups.doc}/share/doc/cups
```

but that didn't suffice.  I don't know cups stuff...
