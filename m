From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.blackfire: 2026.10.4 -> 2026.11.0
Date: Tue, 10 Nov 2026 05:56:39 +0000
Message-ID: <585932.patch.9756b2f714e1@nixpkgs.nixlore.dev>
In-Reply-To: <585932@nixpkgs.nixlore.dev>
References: <585932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585932/commits/9756b2f714e1d883a72a99908b1f1c18637bc38d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blackfire/php-probe.nix | 50 ++++++++++++-------------
 1 file changed, 25 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/bl/blackfire/php-probe.nix b/pkgs/by-name/bl/blackfire/php-probe.nix
index c88d1af11e69..3674b99080e3 100644
--- a/pkgs/by-name/bl/blackfire/php-probe.nix
+++ b/pkgs/by-name/bl/blackfire/php-probe.nix
@@ -16,51 +16,51 @@ let
   phpMajor = lib.versions.majorMinor php.version;
   inherit (stdenv.hostPlatform) system;
 
-  version = "2026.10.4";
+  version = "2026.11.0";
 
   hashes = {
     "x86_64-linux" = {
       system = "amd64";
       hash = {
-        "8.1" = "sha256-qrwrvPX2xq2cMmS0si00DiCBlXiec8QPYot+N1HwsAc=";
-        "8.2" = "sha256-V+pqyuGpLmRwkYKxnSZJ3IG3YuPhe0YN3jmpNmR54dw=";
-        "8.3" = "sha256-+pbjjO3DSY4YW+thIYLupiQ+QEVMx7umR3fXLmR9c2I=";
-        "8.4" = "sha256-14uJeYFVmPekXQEWPgurWYWH1JOy0XSDugfwF1t+eEw=";
-        "8.5" = "sha256-XXe2GECe0VYZWztZn6uvBLpNxSnW/c4Zz+zqEi5Dkdg=";
-        "8.6" = "sha256-bj4RPgC47FV9y5n7EeYUtPD2QOFDN6R7mcxOi4x4ZKU=";
+        "8.1" = "sha256-a77g9Eu+6t0CdJL6mm2FbLxZ3ncaxW53cyAeZLm4yYU=";
+        "8.2" = "sha256-EioQ6+f6m4GLBzoaKZGW7neaMCsHzO6wErfRa1wgRv4=";
+        "8.3" = "sha256-yMjvCjsxaGMEidQaECGjeUkA4MOpq1gEp2rw7bZzwmE=";
+        "8.4" = "sha256-aAaz542yyUfqQQMITl82xi6Doe7fzPjSGEoP8CNGIG4=";
+        "8.5" = "sha256-Mf/vCm7AEZR+fWUQQzJElyPFs545HW61OapwKI79Kj4=";
+        "8.6" = "sha256-r9WKxJ/eWdqkxUKNokw4LLMx1URh5LytlgXxk5F6DD8=";
       };
     };
     "i686-linux" = {
       system = "i386";
       hash = {
-        "8.1" = "sha256-zI3RAnKCUJO1RTCJiICS7MHUnpQvKGwOT17WwtlYJ5s=";
-        "8.2" = "sha256-fDk5VlIIC/ZAikZcNYsdEIiPWnmNEDNFJ+9E0OBuzHc=";
-        "8.3" = "sha256-0YcNeiasxp388k6LG5g0RM912usFoQSjGkMpHaH37x4=";
-        "8.4" = "sha256-XCAl9T9EIjlkAFjVqIbrVYKOKOpJZbgS15eAX09PeBw=";
-        "8.5" = "sha256-SeBSjIaNHADVh64Qy0LKH3SLDo/5CUsIXOArAPo2AyE=";
-        "8.6" = "sha256-DcKQevIjaXuCD72qBgSd/cQNr+iczQU1/repg9ZFY1Y=";
+        "8.1" = "sha256-OKJGdrflQqz463BDiVlNbQaXkomWG3pQtqmN1L4TZGw=";
+        "8.2" = "sha256-tYN1y+3QAjHLpWO0s+FSxn6Nj6p15RqmG3+D9m27mOo=";
+        "8.3" = "sha256-wwJqEZlhmfNu8ABwYsT8PvvQUeZsMgpLQMntlIGB62U=";
+        "8.4" = "sha256-VFvR8wrYRzS2SYxL1Bpqj6/KerqX56O+7WePo6P82W0=";
+        "8.5" = "sha256-+1SH9A+iec2PLjh+yGJ9M/x9LVL/Et5lzeu4DeoZn/4=";
+        "8.6" = "sha256-p82Bi6RHJD8j56TIXiaXCU/hxeA+KnkzmgkR3va2fY4=";
       };
     };
     "aarch64-linux" = {
       system = "arm64";
       hash = {
-        "8.1" = "sha256-xfGUvVK8xMzFyKXLLswYArdYzFVKitDp9iNo67gDwGc=";
-        "8.2" = "sha256-9tG2VOTOn+pZlW0MNgBObuykw7uOnWz08mAcQiqprWM=";
-        "8.3" = "sha256-QFdKoY2RH7bQegjMeHVCDSmdJkPv47WQvUut7BJFalI=";
-        "8.4" = "sha256-G2SOpOYFdCNUxmDmPnMVVdPXtegqdGuc6XSiTrHH/DA=";
-        "8.5" = "sha256-W2WyIq1ELqmswb34TAk1vizKwVnuGxlTSyHwyQBvgYE=";
-        "8.6" = "sha256-4fY7HKMh0UP0rwnbXacvcJ7JaS5VBW+2j2fTPoEWGoY=";
+        "8.1" = "sha256-T+ZreRvkUmL/I+LqlGGIoU2cCNTPNmrqJ/JYx8bQ9t8=";
+        "8.2" = "sha256-zjsX1cS0vKjecTVV8b767HOZD4AWfxzEg03xlW0w8fM=";
+        "8.3" = "sha256-74jOnIWTQYHcZc7K3vM8HwomQegA0basvZATVxJUOWE=";
+        "8.4" = "sha256-CYvfNAYZ26lrgpzMkwvyy7RQDRZKhIpwJZC4+yvJEF4=";
+        "8.5" = "sha256-2haQWK9IBRl0r6fXLV3xdy6Tl6NZgqm4/30YeFakI5c=";
+        "8.6" = "sha256-ICRDAfeB417ZpdqS3IsJaenXVi4z+5ZtIOdm29ILYWY=";
       };
     };
     "aarch64-darwin" = {
       system = "arm64";
       hash = {
-        "8.1" = "sha256-k3pAgvNil3MXX+xEcoMh0JwiWtOMBBu6GP9ReD380bs=";
-        "8.2" = "sha256-lkiKFhLk8O/Zbxje4jiqcqmDllyt5Unq0/mHk/SakA8=";
-        "8.3" = "sha256-hm9z9cHufTqiPaAf6n2e48MbYlu//jxYFvJmc1MaKsc=";
-        "8.4" = "sha256-PHIzFcBkNB0Ro7vj2jUTY39gOEZbcuvtzzff8sJSgL4=";
-        "8.5" = "sha256-fICz5UhbzsX60ygg8ZcqJV3HrgXlZMoTrp/V2I47rmc=";
-        "8.6" = "sha256-qvz0UarQeoiQcrjsaRHu5A5YRaLQw9WUiYFn9nQy1Fw=";
+        "8.1" = "sha256-H7pWwychp2TEqIyeLAfkyQE2JY1mpkWrppVwI3so5cY=";
+        "8.2" = "sha256-REfRTS7lqvW7dqFCsChQ+L4iRF1lU+H2A+tRKkL/JOE=";
+        "8.3" = "sha256-AvBUgG9NpFGMH8byTS60CUExtRXT7BoPI1IAOms5hGM=";
+        "8.4" = "sha256-GrGnrgZSdV5NkRfW5ruZV7yCzj4UWUpX9cgE1fLe7Us=";
+        "8.5" = "sha256-8q/ixJYkLXRTOlK90cTc7Jge2TTEaHdIz9C4T1ugJxg=";
+        "8.6" = "sha256-UXalrvu8KASw8aO21sapWfkg/kPiwcFF2ERUBhSXqiU=";
       };
     };
   };
