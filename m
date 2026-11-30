From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.relay: 0.61.1 -> 0.62.0
Date: Mon, 30 Nov 2026 14:03:29 +0000
Message-ID: <595576.patch.bae004203e1c@nixpkgs.nixlore.dev>
In-Reply-To: <595576@nixpkgs.nixlore.dev>
References: <595576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595576/commits/bae004203e1cd0f11e6904be8caa5cf57c9ec27a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../php-packages/relay/default.nix            | 32 +++++++++----------
 1 file changed, 16 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/php-packages/relay/default.nix b/pkgs/development/php-packages/relay/default.nix
index b31d321645b5..d3bfcf75cbfe 100644
--- a/pkgs/development/php-packages/relay/default.nix
+++ b/pkgs/development/php-packages/relay/default.nix
@@ -16,36 +16,36 @@
 }:
 
 let
-  version = "0.61.1";
+  version = "0.62.0";
   hashes = {
     "aarch64-darwin" = {
       platform = "darwin-arm64";
       hash = {
-        "8.1" = "sha256-9QRkBKQ5p6R9DaiWa5wWjRvzXwVl514Ywt9qN9XhhDk=";
-        "8.2" = "sha256-JI/ibOEMHbZZ6oTFLMWHKoJlfShzssgcPO8aOZOMDl0=";
-        "8.3" = "kyvnlPIuldZa3WmC7eoou7jBrCqi+ZNkvwCl3Yzgwd0=";
-        "8.4" = "sha256-YoOpHY53pPJ4d4dhrM7/OiNEhTlgOCraPxgvOHdxQ+w=";
-        "8.5" = "86WH9u/+5A5qVEbzUbFHbhpoXRXcE7J+UGdDHq6qjYs=";
+        "8.1" = "sha256-yXB4ayxJ2d9guj8jmehFgGVOw0120TfEnIds6c1QNpM=";
+        "8.2" = "sha256-QgcUY0yQr8ub9LvbypP/jXwmX8GmhjOcNGJaoDZWtR4=";
+        "8.3" = "anmY2JV4uOJX231/otE22ly+ai2IFMBEyYSdH8l/EsY=";
+        "8.4" = "sha256-I5PJtj6HHRQsZW4UWMvcZS62QjNcMWdC+upvea35B2s=";
+        "8.5" = "IuU348qYfne0emKzsNJ42SViae4zIcp5t1AD+DveXFg=";
       };
     };
     "aarch64-linux" = {
       platform = "debian-aarch64+libssl3";
       hash = {
-        "8.1" = "sha256-Bhlp5sknuwYj89t8ZV5pI4gVC4xtCocfhUp54MSKwQ0=";
-        "8.2" = "sha256-tNriT4trLc0AjOr+4verVQcCj4pNFB0vK5Yp5rbCf/I=";
-        "8.3" = "sha256-IiFXTjC1tGiC7mGulAeX81RU8Pg6U+66ld6ks5mdqcA=";
-        "8.4" = "DFjV43ZhBV7JWtiHSR2btxG8izpH60DplYetyEvKhCQ=";
-        "8.5" = "9x84xOJ3QMC0CP0EyGqA3cOqT8e+vK3hcFrfdnP6lME=";
+        "8.1" = "sha256-eUxR/IdQPfnF+m0QyNbGPxo3s/+jr+7LF6fX080xUEA=";
+        "8.2" = "sha256-dgGMYdhSG9upGIdM7ISv4zdcbwy3fnic5UmW45uk8U8=";
+        "8.3" = "sha256-AahOd2CM2IKLwKhwPRcEAms0fiEIBJ+0aIz3iJn7uH4=";
+        "8.4" = "jWKRmxb1pe20zqyldr61l2ZgxQy84EsGMXl3HD6J8mE=";
+        "8.5" = "ajEf6uF7HNC2x2Nk3Jho9Iy0ZbDWAiZie6neJv3C4b0=";
       };
     };
     "x86_64-linux" = {
       platform = "debian-x86-64+libssl3";
       hash = {
-        "8.1" = "sha256-zkymXwjIITXkoKIUKHtOmTf8Nu+9JCMKGF9sAUQtcEk=";
-        "8.2" = "sha256-S5Tw19mKF1shWHn7+FS63KqEPVh/RpDYOqPYOq5CB0s=";
-        "8.3" = "sha256-tNYh6bzacO1AEvIALML3NJbXJvRtdi7GeQQ4VMkJkaU=";
-        "8.4" = "1FAkSPvs0ykyxRSWtv1nAaY7CSoe200KpnX2y4MuuP0=";
-        "8.5" = "XqzYRp6VimTLfKMCeNGFV2TRM5JgSPeaeaC2iqt2gs0=";
+        "8.1" = "sha256-5oVwrz5DSLnCpU5jZxr2Fsn82XqGEeoWu5mFmcEsirA=";
+        "8.2" = "sha256-0SyxF8Ggm0G7ZOND92LzighNGyu6tOltGvgnx/noznA=";
+        "8.3" = "sha256-cPejzN80In6ZXMKjx09/Mdz5MRuL7W2tXzyhxIxPmNg=";
+        "8.4" = "L3IBKvITo4TTEWc8DxpWSUJ5sQBrUSTp27ss0MUl4Es=";
+        "8.5" = "uXnTL5UhpsslbaydwOZUNi6RpUh2ZxR1JLa87lyU+IY=";
       };
     };
   };
