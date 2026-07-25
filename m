From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] picolibc: fix 1-char typo for Internationalization
Date: Sat, 25 Jul 2026 19:10:10 +0000
Message-ID: <545713.patch.938c00d56d09@nixpkgs.nixlore.dev>
In-Reply-To: <545713@nixpkgs.nixlore.dev>
References: <545713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545713/commits/938c00d56d0997563d1f4f2e6b9f9093ce99e45f
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/picolibc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pi/picolibc/package.nix b/pkgs/by-name/pi/picolibc/package.nix
index aa5aaf9c170d..46f532248486 100644
--- a/pkgs/by-name/pi/picolibc/package.nix
+++ b/pkgs/by-name/pi/picolibc/package.nix
@@ -44,7 +44,7 @@
   fast-bufio ? false,
   io-wchar ? false,
 
-  # Internaltionalization options
+  # Internationalization options
   # https://github.com/picolibc/picolibc/blob/e57b766cb5d80f23c20d05ab067001d85910f927/meson_options.txt#L181
   mb-capable ? false,
   mb-extended-charsets ? false,
