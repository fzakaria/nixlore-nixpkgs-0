From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: correct Swift documentation on using macro plugins
Date: Thu, 19 Nov 2026 14:50:50 +0000
Message-ID: <590486.patch.6308699db6d2@nixpkgs.nixlore.dev>
In-Reply-To: <590486@nixpkgs.nixlore.dev>
References: <590486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590486/commits/6308699db6d26252095d09762281358926c778b0
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/swift.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/swift.section.md b/doc/languages-frameworks/swift.section.md
index d0caef99fc56..f2c2b014b26b 100644
--- a/doc/languages-frameworks/swift.section.md
+++ b/doc/languages-frameworks/swift.section.md
@@ -253,7 +253,7 @@ Packages that need macros for Apple frameworks on Darwin have two options:
 - `open-apple-macros` provides open-source implementations of FoundationModelsMacros and SwiftUIMacros; or
 - `darwin.xcode-macros` provides macro libraries from Xcode not otherwise included in the toolchain, but they are unfree.
 
-Add the appropriate package to `depsBuildBuild` (because they are compiler plugins that run on the build platform).
+Add the appropriate package to `buildInputs`.
 If you need to manually specify the path for a package because it or its build system invokes `swiftc` directly:
 
 ### `open-apple-macros` {#ssec-swift-macros-open-apple-macros}
