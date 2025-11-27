From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wkhtmltopdf: Add `aarch64-darwin` to supported platforms
Date: Thu, 27 Nov 2025 13:06:29 +0000
Message-ID: <465567.rc2568601900@nixpkgs.nixlore.dev>
In-Reply-To: <465567.patch.ead50bb67d66@nixpkgs.nixlore.dev>
References: <465567@nixpkgs.nixlore.dev> <465567.patch.ead50bb67d66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465567#discussion_r2568601900
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wk/wkhtmltopdf/package.nix b/pkgs/by-name/wk/wkhtmltopdf/package.nix

This is not a universal binary.
```
=> file wkhtmltoimage
wkhtmltoimage: Mach-O 64-bit x86_64 executable, flags:<NOUNDEFS|DYLDLINK|TWOLEVEL|BINDS_TO_WEAK|PIE>
```
Why would you want it on `aarch64-darwin`? Although Rosetta exists, `x86_64-darwin` packages aren't automatically universal, I suppose?
