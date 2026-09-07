From: "Irgendeinwer" <irgendeinwer@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] rush-lyrics: 6.6.1 -> 6.7.1
Date: Mon, 07 Sep 2026 11:48:50 +0000
Message-ID: <560856.patch.2850fb1ce636@nixpkgs.nixlore.dev>
In-Reply-To: <560856@nixpkgs.nixlore.dev>
References: <560856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560856/commits/2850fb1ce636206a847da0fecbf98f2484e9bddb
X-GitHub-Login: Irgendeinwer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0252964315fe980d84675f087e0d77540dd2c7a7)
---
 pkgs/by-name/ru/rush-lyrics/deps.json   | 1062 ++++++++++++-----------
 pkgs/by-name/ru/rush-lyrics/package.nix |    4 +-
 2 files changed, 537 insertions(+), 529 deletions(-)

diff --git a/pkgs/by-name/ru/rush-lyrics/deps.json b/pkgs/by-name/ru/rush-lyrics/deps.json
index 12fffb917d0e..a07e4367a320 100644
--- a/pkgs/by-name/ru/rush-lyrics/deps.json
+++ b/pkgs/by-name/ru/rush-lyrics/deps.json
@@ -77,165 +77,165 @@
   "androidx/collection/collection-iossimulatorarm64/1.5.0/collection-iossimulatorarm64-1.5.0": {
    "klib": "sha256-1DesF86jMSNAYLuQ/hcRjkjVhIcDTHGIH6CBw2fX9wM="
   },
-  "androidx/compose/runtime#runtime-annotation-iosarm64/1.12.0-rc01": {
-   "module": "sha256-//+W6YFH5cDaBDFDIrZ+3Ndec2wmNh8NjYqmlj1Dbxs=",
-   "pom": "sha256-WzSsrjdldPdnmsJOTornMja7u3H/LyuHYkEP4WeaI/E="
+  "androidx/compose/runtime#runtime-annotation-iosarm64/1.12.0": {
+   "module": "sha256-s56BGu3lDeAzIIdkpCk6ZCUozboJOEdXOpR4i6tSxkw=",
+   "pom": "sha256-18rsUUnb5j9PrLT8FCvgvYJZa+yZ0xWCnRLIxm6W9do="
   },
-  "androidx/compose/runtime#runtime-annotation-iosarm64/1.12.0-rc01/metadata": {
+  "androidx/compose/runtime#runtime-annotation-iosarm64/1.12.0/metadata": {
    "jar": "sha256-Xa2E2ft6XskWm5NPUB6nJM8IT6gG5G21hf4fiAqoKzg="
   },
-  "androidx/compose/runtime#runtime-annotation-iossimulatorarm64/1.12.0-rc01": {
-   "module": "sha256-EwEAcCte1bjKIG2GA3fKLXO6gr3xKQyn1uDozv2kiBY=",
-   "pom": "sha256-OkJInA19KGb0S3sSSBdMtFangnICfBPfThaNZ6js2nY="
+  "androidx/compose/runtime#runtime-annotation-iossimulatorarm64/1.12.0": {
+   "module": "sha256-S1XX4ktFqmN3JQ6HAVb3PGC4r0J5awvO8rDVIpHPezY=",
+   "pom": "sha256-e1+/3D1Eptwl6AX1zAHJH+8JIvSQU+x4dCdtWHrBEFI="
   },
-  "androidx/compose/runtime#runtime-annotation-iossimulatorarm64/1.12.0-rc01/metadata": {
+  "androidx/compose/runtime#runtime-annotation-iossimulatorarm64/1.12.0/metadata": {
    "jar": "sha256-Xa2E2ft6XskWm5NPUB6nJM8IT6gG5G21hf4fiAqoKzg="
   },
-  "androidx/compose/runtime#runtime-annotation-jvm/1.12.0-rc01": {
+  "androidx/compose/runtime#runtime-annotation-jvm/1.12.0": {
    "jar": "sha256-4pGmrgGrcaf0ilaOyXRMa/mz9G73L7zesow0B65THF4=",
-   "module": "sha256-p+ToKvren30HIY5hGSVcdd3zYXOX+87CSVomLIFTSnA=",
-   "pom": "sha256-fd/ArvPTRSi0xACPdZ9nx5T39a1MHmjlHlG/ZUBXPdA="
+   "module": "sha256-npsv5VlgGj0+SFugkyk5czdctEhnQJJRMtbafaUAF+s=",
+   "pom": "sha256-C5m2EGx0wPAnW0QQB05x/IYw+j3P0HkfdIogtR9k9kM="
   },
   "androidx/compose/runtime#runtime-annotation-jvm/1.9.0": {
    "module": "sha256-BwRUw9jx/YX9sCztcMXdVbnJUGqfHJYwmVrWtUhbweY=",
    "pom": "sha256-kTdIOF0hz/MrNeJZUR7w4mo4lt9+4P8Sv2rGEOreq2A="
   },
-  "androidx/compose/runtime#runtime-annotation/1.12.0-rc01": {
+  "androidx/compose/runtime#runtime-annotation/1.12.0": {
    "jar": "sha256-GQ42On8pUXlPW08JhtpFTzmkJbh3mbLVksKniXLRdd8=",
-   "module": "sha256-DIZWrSaXbPWDBpEAEh6cGTG+U+FpetM2VAH4d5r8Q/o=",
-   "pom": "sha256-OQLIYffdZSlMeVDqxmtyOot/peKh55JZtJ4TCCpiwkQ="
+   "module": "sha256-nTODCWzcWoVk3adQkvmHo5BWYNsf3S4y5qCp/BHWxhY=",
+   "pom": "sha256-aMes6ylHYoUpJ3RvnWhQ1gbTBmBpbWSvzsrakVm/9oY="
   },
   "androidx/compose/runtime#runtime-annotation/1.9.0": {
    "module": "sha256-aI/PepDHx6su4gF+reuc2inzWuF+aq3sct/QdA8C5iQ=",
    "pom": "sha256-0Vin/5qk2CFOCF+dXHndAAKjLRgWoCOqn6omucRtg6c="
   },
-  "androidx/compose/runtime#runtime-desktop/1.12.0-rc01": {
+  "androidx/compose/runtime#runtime-desktop/1.12.0": {
    "jar": "sha256-7TkNe/e9upUTWdEn9MHd0iP1NfWmpjB4xcWsa2kk6wg=",
-   "module": "sha256-i08jxocivBpbYiV8uA58nVg+Vy47FehjOsA8PZHB/6c=",
-   "pom": "sha256-tiSxRCpivH01VzDiVSaUWQBBeOAH0DI0GdxBqqYJagM="
+   "module": "sha256-gM0FRHSenyHAJUH5Jn+/7qcs+Ud7pH051SmTNy8Ss1Y=",
+   "pom": "sha256-mdZEaIiGb+0OWyo4G1yTiyIQNoVNmjwY+KUuRPos3Jo="
   },
   "androidx/compose/runtime#runtime-desktop/1.9.5": {
    "module": "sha256-0uaVpFhXzQa/Z3AZUdOjzt2ERj9oWXl/ih7bx/JnGa8=",
    "pom": "sha256-TenpMz1cOCgcND5Uf7DSdIikLlCKSVu7tOc4IqR/tmI="
   },
-  "androidx/compose/runtime#runtime-iosarm64/1.12.0-rc01": {
-   "module": "sha256-7nvHS+iB9srJv5DCfQ19DdODWvH8Zbr2mRFypA+qjWY=",
-   "pom": "sha256-UPei4stwwnOP9sKTNmftEQQQ8pUwmWN7xxy0YZaue+g="
+  "androidx/compose/runtime#runtime-iosarm64/1.12.0": {
+   "module": "sha256-OuCb62HsUENZbYRYPfpg6kfqsNHFkhIE2hblxpL0Qyw=",
+   "pom": "sha256-8yaG5lTwefa3pUBjeX2o2xpMvyaE6yjqrQhdcSiIFkY="
   },
-  "androidx/compose/runtime#runtime-iosarm64/1.12.0-rc01/metadata": {
+  "androidx/compose/runtime#runtime-iosarm64/1.12.0/metadata": {
    "jar": "sha256-FuIIbJApQEWVyNFnU6BpHb2Au2Jd7oeUjV2GnAsznVY="
   },
-  "androidx/compose/runtime#runtime-iossimulatorarm64/1.12.0-rc01": {
-   "module": "sha256-zzuEpvJdI4Ihk9E0LaQ7I2fW8L08E4ZTxIcOcNiTE3U=",
-   "pom": "sha256-wATxZm5NKICTZtNkH7axUUH+VfTGKV4WZD95kdYnPqo="
+  "androidx/compose/runtime#runtime-iossimulatorarm64/1.12.0": {
+   "module": "sha256-qmRWRV/KNm1ll++9H8Y8M+30ttKitaBofGl6TPT+Y8w=",
+   "pom": "sha256-df8Fpd7exUkg/nCvQOc7SWLav6KWZQVCD/6B4tlhZGo="
   },
-  "androidx/compose/runtime#runtime-iossimulatorarm64/1.12.0-rc01/metadata": {
+  "androidx/compose/runtime#runtime-iossimulatorarm64/1.12.0/metadata": {
    "jar": "sha256-FuIIbJApQEWVyNFnU6BpHb2Au2Jd7oeUjV2GnAsznVY="
   },
-  "androidx/compose/runtime#runtime-retain-desktop/1.12.0-rc01": {
+  "androidx/compose/runtime#runtime-retain-desktop/1.12.0": {
    "jar": "sha256-m35ip98zPDPv+eGm1sJQik2P5LekN3gHVTj+PaS8RIU=",
-   "module": "sha256-wc/fiU9T8rOhA1+2Lz0RdsKbdCwC5yCQavjqtiLwmSY=",
-   "pom": "sha256-JDwmm9h1UgDiCOv8779IRg0k5C90ThBabnA+SdhU3NA="
+   "module": "sha256-RyJ5l4eVz/keoWIEVZxujtuLkxVXAd5LtN35vXPfVbY=",
+   "pom": "sha256-l02DhzvBTVyRR1LYSHMxLx577UzJv1MuIwBS5xQDUU4="
   },
-  "androidx/compose/runtime#runtime-retain-iosarm64/1.12.0-rc01": {
-   "module": "sha256-g+KJnQXARZUxVXX+1Kz/J3pzal7tgxsgSCs5TMv9gXk=",
-   "pom": "sha256-yZ2//lgdrpjWk7yPzbYJJTee6eBvnRx+3Mqipygpmrg="
+  "androidx/compose/runtime#runtime-retain-iosarm64/1.12.0": {
+   "module": "sha256-d3Mo7bwl4kcM1toMMUD5RJVipMQCwMMNCWAYQJh3CAc=",
+   "pom": "sha256-/yTxsqy51YChmG946vVcZfW212LCbG7SUEikn1nquNk="
   },
-  "androidx/compose/runtime#runtime-retain-iosarm64/1.12.0-rc01/metadata": {
+  "androidx/compose/runtime#runtime-retain-iosarm64/1.12.0/metadata": {
    "jar": "sha256-cppGGU+23tpMHUMFgdBACN9V5b4l5xUSlSPLXhnpPNA="
   },
-  "androidx/compose/runtime#runtime-retain-iossimulatorarm64/1.12.0-rc01": {
-   "module": "sha256-xZv5rk8JGYp4yWEr3WHqFzxLA0oVHSl/vE7gY3u9hUo=",
-   "pom": "sha256-yiePuRdDgMKIjgL7ViDF8pOrDx4xIU8xX/dH7LlK1zQ="
+  "androidx/compose/runtime#runtime-retain-iossimulatorarm64/1.12.0": {
+   "module": "sha256-0aio8TQzhB+kSUcHu0zfx9UOsCCCYWySNcC2alueutQ=",
+   "pom": "sha256-0GpbjzhHlB9H2JtM9Xl3of5YvHs5W9/OT2njnp/Ks1E="
   },
-  "androidx/compose/runtime#runtime-retain-iossimulatorarm64/1.12.0-rc01/metadata": {
+  "androidx/compose/runtime#runtime-retain-iossimulatorarm64/1.12.0/metadata": {
    "jar": "sha256-cppGGU+23tpMHUMFgdBACN9V5b4l5xUSlSPLXhnpPNA="
   },
-  "androidx/compose/runtime#runtime-retain/1.12.0-rc01": {
+  "androidx/compose/runtime#runtime-retain/1.12.0": {
    "jar": "sha256-o2qxCWSG9aiFkeqG9u1S8RLD+E8b+cM0PcGS00EOhCo=",
-   "module": "sha256-bFVNZ5QwYZlBVCrdPJFtMUC4JCM9YIcD/VZQYD0zau0=",
-   "pom": "sha256-RYeVrx+KKZuXQWo0w4EC2FMS4TzoLYz+oi6ywDxaFUo="
+   "module": "sha256-7hf02XzWtYpArlqsq25WzSoCmbFjFpWzifWUePNDLsc=",
+   "pom": "sha256-LDBDCjXWQtE5AvlR8kpSWP1b7Q9wR1XIGoRFSIL0vnA="
   },
   "androidx/compose/runtime#runtime-saveable-desktop/1.10.0": {
    "module": "sha256-MljlZxBp1oUtJ1CR+ZrpsWp8yL/jQmkGsi6zEDQBqIM=",
    "pom": "sha256-JI4r3g3cdk8m91WegRTy139e35IGddXXvXk1VD2N8sg="
   },
-  "androidx/compose/runtime#runtime-saveable-desktop/1.12.0-rc01": {
+  "androidx/compose/runtime#runtime-saveable-desktop/1.12.0": {
    "jar": "sha256-BplJZnQJq23iEFP5/b/whpriofcKchLNuJ59QJ/SVSw=",
-   "module": "sha256-6CXJ/7IAb0XuqqJ8LAoXAcMD0kVvhFx+/TrhtZPTQ6A=",
-   "pom": "sha256-lo509J0vgCp0Ee+weiXPK3ysjW5CDDl5KJnUXqVZDTs="
+   "module": "sha256-+3puyJRYDQQ0tajUunVG556U0Q/diripEp08uPYdI/Y=",
+   "pom": "sha256-FvIysh97ilzIF4lKSnt/DFzJhlHqxLSOVTnFzYWcPd0="
   },
   "androidx/compose/runtime#runtime-saveable-desktop/1.9.5": {
    "module": "sha256-mbDLMWye4TS4llXWhVMNT7LEYuflQSxx9VHJ2Qz/7mQ=",
    "pom": "sha256-ECQS9QZxdiVSHLsR/IdrDPiG2GVkAuLQWLrQYx/5KRY="
   },
-  "androidx/compose/runtime#runtime-saveable-iosarm64/1.12.0-rc01": {
-   "module": "sha256-CUjmuNMnoopE5GstGUgPF0sGULGKPoM8Dy7bK5ix45k=",
-   "pom": "sha256-oGT4xyHxcTny2qYFs0hXWm9t7vovlvRFOjCPDIjrbK4="
+  "androidx/compose/runtime#runtime-saveable-iosarm64/1.12.0": {
+   "module": "sha256-rEXCSaqXt7384pQdxFiIU7ARjxE1agDd0t4/8fDSOmI=",
+   "pom": "sha256-PJciICiS+SOiZ03laZHE6xOM1eNEP93GXaJW5V5OyeM="
   },
-  "androidx/compose/runtime#runtime-saveable-iosarm64/1.12.0-rc01/metadata": {
+  "androidx/compose/runtime#runtime-saveable-iosarm64/1.12.0/metadata": {
    "jar": "sha256-jTF+RpsinmXZGksBd93lemdMRGiyZB8wuJn//ZRW2i0="
   },
-  "androidx/compose/runtime#runtime-saveable-iossimulatorarm64/1.12.0-rc01": {
-   "module": "sha256-7BHsLirIzFIxOSxQkOFViqQ8aGOvQy/nddd1ekehOfA=",
-   "pom": "sha256-+lTEOF1TbiYmZXu9095lvpcQ8SlnSaPPdVIwKBI9T/I="
+  "androidx/compose/runtime#runtime-saveable-iossimulatorarm64/1.12.0": {
+   "module": "sha256-aIxp5hj+nDaTvC6sOtgq3v5ZdJMtht1nQXbV7u4JgRU=",
+   "pom": "sha256-huts9C0ty3nqkIaJll/BBRaR1Q2kjCXy8HnvyBpQVwg="
   },
-  "androidx/compose/runtime#runtime-saveable-iossimulatorarm64/1.12.0-rc01/metadata": {
+  "androidx/compose/runtime#runtime-saveable-iossimulatorarm64/1.12.0/metadata": {
    "jar": "sha256-jTF+RpsinmXZGksBd93lemdMRGiyZB8wuJn//ZRW2i0="
   },
   "androidx/compose/runtime#runtime-saveable/1.10.0": {
    "module": "sha256-g1iXF06+4evPAQAGYfbPzIrtyh2/TRfLdiRaU0e48Cg=",
    "pom": "sha256-E6DoMiUeWD1rRcrCBUZZBsJFlZR3z1W+u4N//gma7qw="
   },
-  "androidx/compose/runtime#runtime-saveable/1.12.0-rc01": {
+  "androidx/compose/runtime#runtime-saveable/1.12.0": {
    "jar": "sha256-16wwfVhrLKq/C97ElJohyPSaZT+miOZi2fSn6y2UdW4=",
-   "module": "sha256-RYu6l2J4NqKtWtLbvPBxHJROOaT6bFS2mG/uzaHz7HY=",
-   "pom": "sha256-2ENMzc8uPY7oB6Jg/f3cida1OiWstHRMsk6Y7ctstN4="
+   "module": "sha256-fRcJHxEKlNnW92qGxdnInaE34+GlfdNjud5DQCqd7MI=",
+   "pom": "sha256-pV1s38giSiuBPC+3brG5mfWagMrJaidGmSYlsjVXO1c="
   },
   "androidx/compose/runtime#runtime-saveable/1.9.5": {
    "module": "sha256-U27v7Z1ajxdLteMIqJ1tDpO9S/y5eEjqNZZORVtww1o=",
    "pom": "sha256-JPLaWMTm+Gj5naF/bYQQHUcQ/JCUDIL8Jy4QPg7pRnU="
   },
-  "androidx/compose/runtime#runtime/1.12.0-rc01": {
+  "androidx/compose/runtime#runtime/1.12.0": {
    "jar": "sha256-Uw3Kz0MR3smRhm/mzppi0Xvg4RBxk4t/sfmbLqdtcLQ=",
-   "module": "sha256-//MKRlmDx1eAUB2ofDNf/AlPtST6BVw0z2cGEJ9yVcQ=",
-   "pom": "sha256-B3zdDi65BsM7GKSRsQBAguW3odLojM9BmVgQ/SZWpD0="
+   "module": "sha256-TPlhVTo6CjuEdbfoUBxBMptHR171educQz2Zm6gzXDs=",
+   "pom": "sha256-2guy2FQoR+su5iCHKmU1vP8IZP5Mncu5ov/31WxgyOM="
   },
   "androidx/compose/runtime#runtime/1.9.5": {
    "module": "sha256-I9rsvdWexb/rQmWRtBtSaqjWlj58xU8i0sIjktld50I=",
    "pom": "sha256-UeXUZwzRCtjGC9vD3cMHMFo7l+mh+ntAXI52QJa6CxU="
   },
-  "androidx/compose/runtime/runtime-annotation-iosarm64/1.12.0-rc01/runtime-annotation-iosarm64-1.12.0-rc01": {
-   "klib": "sha256-2TJG2I7WKU4lRRK5ILACEFEAN5SiE6gSnSpW+j0Zsi0="
+  "androidx/compose/runtime/runtime-annotation-iosarm64/1.12.0/runtime-annotation-iosarm64-1.12.0": {
+   "klib": "sha256-6Dx7hvBwbyHOjL2Mu6CNLahmnCnR7k+uqmQEXrVyCEs="
   },
-  "androidx/compose/runtime/runtime-annotation-iossimulatorarm64/1.12.0-rc01/runtime-annotation-iossimulatorarm64-1.12.0-rc01": {
-   "klib": "sha256-YdjPXdOP/eoZIFeY1VMo3/2MslqBB3zid0u4pS1FMmE="
+  "androidx/compose/runtime/runtime-annotation-iossimulatorarm64/1.12.0/runtime-annotation-iossimulatorarm64-1.12.0": {
+   "klib": "sha256-O7t1gu23GCKY7WxEgJ2PKKavYWD/hKpPB0EzWbkzM/E="
   },
-  "androidx/compose/runtime/runtime-iosarm64/1.12.0-rc01/runtime-iosarm64-1.12.0-rc01": {
-   "klib": "sha256-wsevUWNOOCQ4HVpABKEZdIQUXHzS7RsXYlpW8Bq8guU="
+  "androidx/compose/runtime/runtime-iosarm64/1.12.0/runtime-iosarm64-1.12.0": {
+   "klib": "sha256-ZhPZqX5PaKnhfl/FILAnzp131KZfL9V6Dh5KIv5xGpY="
   },
-  "androidx/compose/runtime/runtime-iossimulatorarm64/1.12.0-rc01/runtime-iossimulatorarm64-1.12.0-rc01": {
-   "klib": "sha256-B6xXtuVfG/vUqdgBdTcEL9CYrfRoSFqvj4v0NwGHy9Y="
+  "androidx/compose/runtime/runtime-iossimulatorarm64/1.12.0/runtime-iossimulatorarm64-1.12.0": {
+   "klib": "sha256-YfmJ4h/zcwFkUDLi5SgBqHv2pOZWcHMUi3CBmfoOMI4="
   },
-  "androidx/compose/runtime/runtime-retain-iosarm64/1.12.0-rc01/runtime-retain-iosarm64-1.12.0-rc01": {
-   "klib": "sha256-0QfbEkSIPepCaVglHVcd1WfTS1T7zWWy//wjvfh6hl8="
+  "androidx/compose/runtime/runtime-retain-iosarm64/1.12.0/runtime-retain-iosarm64-1.12.0": {
+   "klib": "sha256-3vZgG1tffhoMRNewXONedHsUMeax/zupFHxrbug0YfY="
   },
-  "androidx/compose/runtime/runtime-retain-iossimulatorarm64/1.12.0-rc01/runtime-retain-iossimulatorarm64-1.12.0-rc01": {
-   "klib": "sha256-AdWGI9GudgoFIkpRJ3BlL59NZubhzXDIPfZFi0g6vhI="
+  "androidx/compose/runtime/runtime-retain-iossimulatorarm64/1.12.0/runtime-retain-iossimulatorarm64-1.12.0": {
+   "klib": "sha256-mtURoR6muo+GGAtLnGJWmbgTQj+1G1B1Y4NAp0m1KI8="
   },
-  "androidx/compose/runtime/runtime-saveable-iosarm64/1.12.0-rc01/runtime-saveable-iosarm64-1.12.0-rc01": {
-   "klib": "sha256-+P5MI3mPawQK5Iv0Zk5MDg9GSe3SestGN4kHX2Vi0Ks="
+  "androidx/compose/runtime/runtime-saveable-iosarm64/1.12.0/runtime-saveable-iosarm64-1.12.0": {
+   "klib": "sha256-DVk0BLRg8MIgu8c3igbFYrX5fFAHTZWNTKzqxLdcz8I="
   },
-  "androidx/compose/runtime/runtime-saveable-iossimulatorarm64/1.12.0-rc01/runtime-saveable-iossimulatorarm64-1.12.0-rc01": {
-   "klib": "sha256-s5oiyq7N7z52bqSWq4nawo1LB5XxcJpLMYP6FlYN0q0="
+  "androidx/compose/runtime/runtime-saveable-iossimulatorarm64/1.12.0/runtime-saveable-iossimulatorarm64-1.12.0": {
+   "klib": "sha256-u71Ccv0jhu48475A2oDtqQSOQoosMNOcI6119Y0SVN4="
   },
-  "androidx/databinding#databinding-common/9.3.2": {
+  "androidx/databinding#databinding-common/9.4.0": {
    "jar": "sha256-goFjgqKp3sTwqxfHnO8IqeT+S5fYlqwg1/IVtt14ixg=",
-   "pom": "sha256-kCnahq4ft2D7Q910zOJDJRCU+n0ARl3M46VOjpySYR0="
+   "pom": "sha256-quxZusywWGV4L5QNXcvF5Qsisc9sAOpi/HzFK4Q+XjQ="
   },
-  "androidx/databinding#databinding-compiler-common/9.3.2": {
-   "jar": "sha256-RXaRdwc1H151FTgsB4BlH++TusFT9PZBadbPd6VMCYE=",
-   "pom": "sha256-ubXITiLuVrbwPCITqKR3ySdIHEjAE99TOUspxrz3bdY="
+  "androidx/databinding#databinding-compiler-common/9.4.0": {
+   "jar": "sha256-LAckG6blng/13BpgNRKwFH1rMQwZkBp1DRnAydQNdy8=",
+   "pom": "sha256-XdU+cUa9vNPmsMl+XlNKUG9JTsPvTT3FhZqKJaMJ6GY="
   },
   "androidx/datastore#datastore-core-iosarm64/1.2.1": {
    "module": "sha256-l2ux5x5HqiUTO/KbcOtuFUcfb8Puhyj1O6bm8DVC2EE=",
@@ -950,128 +950,128 @@
   "androidx/sqlite/sqlite-iossimulatorarm64/2.7.0/sqlite-iossimulatorarm64-2.7.0": {
    "klib": "sha256-Xtm7uPfcM0uYNte8uY4dn2UtXwOGlAZPrp230r9JW0o="
   },
-  "com/android#signflinger/9.3.2": {
+  "com/android#signflinger/9.4.0": {
    "jar": "sha256-fYISbJSDtUAXOmWwNU/ifwZ+yFyOZGdnlYc2QKBrKI0=",
-   "pom": "sha256-A+WKoTitDW6sefNGzf7bJchECkFxQ+/y2fOR4Zinpvo="
+   "pom": "sha256-9syUmkCUVXkeyVHqGB9P8NtRf+a5vTSx/dmWZYyJrp8="
   },
-  "com/android#zipflinger/9.3.2": {
+  "com/android#zipflinger/9.4.0": {
    "jar": "sha256-ChmE0UzIBw9zTdzFqUfxIt/uNkzb4YWVr7aRqoA4kOA=",
-   "pom": "sha256-Bew9Gs7dMsajgmhHcbwU6/313PsnraObceyvdiqmTks="
+   "pom": "sha256-vUigHvlWaCp6RwtW9rnDACFfRAgQZX6sZtCJ4LQsKWU="
   },
-  "com/android/application#com.android.application.gradle.plugin/9.3.2": {
-   "pom": "sha256-rmYSda9VfBcLaMIqraLd6u9HM6YeJzyscHAFGaykFAU="
+  "com/android/application#com.android.application.gradle.plugin/9.4.0": {
+   "pom": "sha256-YBSNhZde90aNKqu9JUHu0PFkVIFjS4EhTSwjXAeSAyY="
   },
-  "com/android/databinding#baseLibrary/9.3.2": {
+  "com/android/databinding#baseLibrary/9.4.0": {
    "jar": "sha256-lroqXwAIRtMXrN2Q3mp0KXAaxWVz3izMhCPSukBEb9k=",
-   "pom": "sha256-tD9wOMwREzFAmAkJziQ2S8o4JLCfBAlZfxaJPbiQ6gU="
+   "pom": "sha256-uQuC7gXc4uH9fuO6PwRNS0994XhvDW5kKVvMebkoM3M="
   },
-  "com/android/kotlin/multiplatform/library#com.android.kotlin.multiplatform.library.gradle.plugin/9.3.2": {
-   "pom": "sha256-I6gGtFhwCbS4YTi3hpgExzSkagS6Fo8ITerOoiOdxyA="
+  "com/android/kotlin/multiplatform/library#com.android.kotlin.multiplatform.library.gradle.plugin/9.4.0": {
+   "pom": "sha256-qyGYGb2jIOhiCy/BCAHChn/rtlpK9opEJ57FbzK/Of8="
   },
-  "com/android/library#com.android.library.gradle.plugin/9.3.2": {
-   "pom": "sha256-O/9gdXL1spseaXLlwCxE84Sw5xJaLV/hnSnKb/CMM0Y="
+  "com/android/library#com.android.library.gradle.plugin/9.4.0": {
+   "pom": "sha256-x6VIUWpZFnZRNVqK0rensd0cu9rNi/DX6DcjQcaNSlQ="
   },
-  "com/android/tools#annotations/32.3.2": {
+  "com/android/tools#annotations/32.4.0": {
    "jar": "sha256-MukCJq5Me1ntYbBmia6DVrqwgM159laUVf2SklQ5ozk=",
-   "pom": "sha256-K37dh44fDY900TdBW4QM8SvhLEG3cOn9/JxzJIsyG7E="
+   "pom": "sha256-qTOD3HPfY35DHxdNiOGrVLAbrRCDurWKdg6udzk9Ohg="
   },
-  "com/android/tools#common/32.3.2": {
-   "jar": "sha256-zbbe5XThrkH0B7bF/kwXWq7yJrQXKuUu6yb1toMS2xA=",
-   "pom": "sha256-LPgABrTM39/kdw7fcrJqNXatMNd8kfNQdJRd7oXvlgE="
+  "com/android/tools#common/32.4.0": {
+   "jar": "sha256-5S4JcRmjSpcg3+06vyfCVgWPtiEEFEk2L3k+/9ZYrRc=",
+   "pom": "sha256-q0bGo1JqP/2GFiBOZ5fWjxvrsDbGAcx/ZBHK1Ho21N8="
   },
-  "com/android/tools#dvlib/32.3.2": {
-   "jar": "sha256-UuJ/E2TNtdT1MfUuTuxa5I2gQNqpQX1PBt32oXmaBl4=",
-   "pom": "sha256-fqHHJjCv94rs2g1unoxMUQ/7azH6XT7ur0Ax53qKj8w="
+  "com/android/tools#dvlib/32.4.0": {
+   "jar": "sha256-/5EKc0m8fyLtJgHuSK0npsW9J7WfgsRhChLQpMRov0U=",
+   "pom": "sha256-oop5BaJQ4nSufKcoo6s8SwvtkAitx83xI3mU9yAxvi4="
   },
-  "com/android/tools#repository/32.3.2": {
-   "jar": "sha256-uUcLsB+9j8rUhH4dEJZ7IPqTJVNhwNKyED/G3P8TsXc=",
-   "pom": "sha256-h3a3Bh2eLWfpn1Ilk79Z9LSmDE8wLx3K4L4IJpLLsQQ="
+  "com/android/tools#repository/32.4.0": {
+   "jar": "sha256-n9QZ8zB75jOq97ArUoMlIcEwDUv5BYzug7sRE5mQp/k=",
+   "pom": "sha256-pd3QCB3GcQeNLR45tNEIbF8Jc9HVcso5rbnFK+2ron0="
   },
-  "com/android/tools#sdk-common/32.3.2": {
-   "jar": "sha256-fTQwgkEHHkgvR8y3xbpT6DhYNmkFBhl5rk7UYjxtzdY=",
-   "pom": "sha256-n52kfH5IOfkK7QjXfK56GRUlfit6c/95NTu4Nhqp8Yg="
+  "com/android/tools#sdk-common/32.4.0": {
+   "jar": "sha256-Dvg/XyEvL86DAKFnuiVtHNgeTNpq3IaPcCWo290q4U8=",
+   "pom": "sha256-op54qbU8hJQN1+o2GXe9DoMo3LyvO3zj5BZhOKKlDao="
   },
-  "com/android/tools#sdklib/32.3.2": {
-   "jar": "sha256-RDPKN52wqfe9Cl1bkxsKxnF0exB5FwbcDUKjSNrLt4I=",
-   "pom": "sha256-nvRYlErLfGHpYQ3ZdCDcgNHEnRk8t1mZDRdFgEfK+zg="
+  "com/android/tools#sdklib/32.4.0": {
+   "jar": "sha256-0Lvg4DFVp73ZusA1Z7ayZ5f4GnePVdXq3D5x56CidDQ=",
+   "pom": "sha256-vpumml4p3z5X6bCa5SJK7sGU4n2ogTlmp91A3wmcHqw="
   },
-  "com/android/tools/analytics-library#crash/32.3.2": {
-   "jar": "sha256-ieM7Pq8F53V2yIyhSkWMR9/gc177+kjuGOX6hflfbyo=",
-   "pom": "sha256-W32ipPWHMaR99HeB35I9ohWYWuUzJcNrUn8a4s2L/ms="
+  "com/android/tools/analytics-library#crash/32.4.0": {
+   "jar": "sha256-ecDn1TMmMbutPABYaF6QJwpMLjB8twTZMfr8DY+wOtg=",
+   "pom": "sha256-InxHCLcCKTB0tfJW5sf1EvhLYVlq0OmAGKTYg1Iq4wg="
   },
-  "com/android/tools/analytics-library#protos/32.3.2": {
-   "jar": "sha256-6eP1AhuOxkFpsumkkjK76LKiPi3PMSI/mCFjIWsy0w8=",
-   "pom": "sha256-4c9FvBWJOVij8C2qeJAIVmzbLZXNbiXeao0pTrmOkN4="
+  "com/android/tools/analytics-library#protos/32.4.0": {
+   "jar": "sha256-VKky4VWeO0po39DVLyK89DaALwY/72yzIAP5HH3UPGA=",
+   "pom": "sha256-mjT5N6ZSy7Jdgy+lZdirKAJfqRNShkurhf5rz5+yTyQ="
   },
-  "com/android/tools/analytics-library#shared/32.3.2": {
-   "jar": "sha256-FyoDexHa4PLLa1xHoAHJAa/PNjHGN1JvVF5FF7lztos=",
-   "pom": "sha256-IFKVZM/QsAnmAoDJb4GCMuHw1umpK+yDMBla2/P2r7o="
+  "com/android/tools/analytics-library#shared/32.4.0": {
+   "jar": "sha256-bR6f5D0n/BqpnleSKFkFx/jQgdlnR6rbHnbMCN/9tT0=",
+   "pom": "sha256-//d+01bLsmWod9JfbNSpPR4b34T8cItlyDBAfcNZ0kg="
   },
-  "com/android/tools/analytics-library#tracker/32.3.2": {
-   "jar": "sha256-8IPoJieYHb4TErXoBelHDSa0/1bQmuj93M6Phi0ugHo=",
-   "pom": "sha256-+TXq1rPLCIykP9oqnhp5UOnrevhbHPUq2di3ZLeTyqk="
+  "com/android/tools/analytics-library#tracker/32.4.0": {
+   "jar": "sha256-qbAtqsMtD1kIpepi+9FA+dOmulE61xhn2+77suK/3RM=",
+   "pom": "sha256-9bwF3xr+rWR2MqYHkdcekmujAlElV1e9b+IezOX3H0w="
   },
-  "com/android/tools/build#aapt2-proto/9.3.2-15703166": {
+  "com/android/tools/build#aapt2-proto/9.4.0-15978811": {
    "jar": "sha256-W83XH954Y8aMZ+5Kac+GIG+9Oi3mb1o+RiXOX7Tq0rU=",
-   "module": "sha256-K9hUCIt3I/vpNRQ3GZtjNp/cutsolhSnnul/E9axh04=",
-   "pom": "sha256-dqkYT2XUBVUXxFjIAodV5uwnX/pmULnc6It7MgnBv+U="
+   "module": "sha256-LFQF4gyCnpVFunvRqKX+Bw8kKdxTiBIoeNzXshHMnZA=",
+   "pom": "sha256-xlebmGEZkEfCabVfesvZsAbk4QyuA32sdlo0T6wclik="
   },
-  "com/android/tools/build#aaptcompiler/9.3.2": {
-   "jar": "sha256-qqPajpWKyUwzUihCJMgsDxU9y8k3bZ3cDY6TUIeEkwI=",
-   "module": "sha256-iMQbrUZ8Yc5to6ci3LSi5Zi/kNMiNF9D9PG5zxvYeCQ=",
-   "pom": "sha256-MN/yvAgbpjcVomid63l/NbiZJfpacM5WCHxMUEC9Ack="
+  "com/android/tools/build#aaptcompiler/9.4.0": {
+   "jar": "sha256-4q2jI2kkULb93bPpe9ZZXAONelgIN3scDwtjrieS0t0=",
+   "module": "sha256-Wd4rxQwWbLBoeYBdwtFChPWvD8n7l7CmL4YpmaIlYOw=",
+   "pom": "sha256-VLPguWcC+tql6ypogOQShKNWzXTtp2l65TUH910TR2o="
   },
-  "com/android/tools/build#apksig/9.3.2": {
-   "jar": "sha256-VizQqIiQlg0uzkjhFsYfEociIvHcwwaJB5k4K8AZsgE=",
-   "pom": "sha256-Fu1El8G49jV9Eg4Jg1FIpB7R2EPc0tQiKt+NrvdCLII="
+  "com/android/tools/build#apksig/9.4.0": {
+   "jar": "sha256-euLlmAx32FPjUTB07nyCK73NzeFmiInRf6p/6LyKqCE=",
+   "pom": "sha256-3tu22Ha6+7TPbUpWY9nOyXZnLG9JJF/2Njiles7kbnM="
   },
-  "com/android/tools/build#apkzlib/9.3.2": {
-   "jar": "sha256-pxRphRErupEYwEsOl0W6tzamZzqBQ/FGfC8+TCYr3iQ=",
-   "pom": "sha256-Iafgq5+4oagiLcZ5GzbhQpPs7c/JGt9JnWLTVpayLd4="
+  "com/android/tools/build#apkzlib/9.4.0": {
+   "jar": "sha256-SxYYnuYKY6srBN363k6FHIWX+tkXkjxNsUBsEFckEH4=",
+   "pom": "sha256-7eGEWiYznP4MqOb+cOukSkxr+5BV7WqIKVVg/VGqC6c="
   },
-  "com/android/tools/build#builder-model/9.3.2": {
-   "jar": "sha256-nLuZCC88Q7HMZSZ2Jxv7ZCqJ1yDszedyxqS7BDmPVJ8=",
-   "module": "sha256-e6DlAOiHmH3bNvS36o/N4NwZ+fRjwPGD0xX1v8TYzqg=",
-   "pom": "sha256-0iejMWZwix5BrBgjbJ+LZ5l9ILQdwB3y5FlWAm4KEa8="
+  "com/android/tools/build#builder-model/9.4.0": {
+   "jar": "sha256-nsN9nWGIyErztKeBNLWkLnya7hzeAWnRPhVeHW7oFUI=",
+   "module": "sha256-lo0stT7ndEWhDNuE/cCIAPAfiYVlyJSNxUw/GGZyj+w=",
+   "pom": "sha256-59Gd8IUJaPiMLKPJBapQzG89pv6uIyx7KiGqWXElks0="
   },
-  "com/android/tools/build#builder-test-api/9.3.2": {
+  "com/android/tools/build#builder-test-api/9.4.0": {
    "jar": "sha256-PN8Mr4sqEE62I51Oo+labCC6Lnb6CtETTI6T53V71DI=",
-   "module": "sha256-c+YSohpB8BQilnrDWLAGzqDOYfPjGVzhEhl7cwAcCgA=",
-   "pom": "sha256-ASmqA6HfvzCjNGXO3WbpRMwFdJ3qnhU7t+Yh0HoTxe0="
+   "module": "sha256-0s6SU5r2D9ECWw1jO2YmJz6z2H+prY6RnDjtUa/IJ2I=",
+   "pom": "sha256-U2jFsxgR9DOvic39SQy0B8Cpt/a1T1saqE5o4e57tj4="
   },
-  "com/android/tools/build#builder/9.3.2": {
-   "jar": "sha256-IN0WaIm4EIJDsBl3m9/s96CCCK5BZfiKKjQi80rp4oI=",
-   "module": "sha256-/aoGrSlU0WkMX2nBS0F9NegOHq91WAMBZ4Glik7yp04=",
-   "pom": "sha256-JBh58PiDTWosVtEldnioaEcYfq6ifeOGVR+3a4XUQIw="
+  "com/android/tools/build#builder/9.4.0": {
+   "jar": "sha256-3McSbOkHergRO8KVGOaOQrBascntBTufl/RuJXOWSF8=",
+   "module": "sha256-0sJIhUQLCtAf1bJfDAB4OXEfXDtyCF6ibjN9/gviJwc=",
+   "pom": "sha256-92Ww/zo95ZmP7mEQ6Em6GRQC1ZSx/F/q2kkupi3AB+c="
   },
   "com/android/tools/build#bundletool/1.18.3": {
    "jar": "sha256-zK0YUU/ZfbAQhWsrvtQPSB+LqTSTaMl65U1y41Z9AXE=",
    "pom": "sha256-+mdLOblsrpgBXzhQ82bP6wD+bHrqLZCyDAF7kOCZba4="
   },
-  "com/android/tools/build#gradle-api/9.3.2": {
-   "jar": "sha256-CQYmayNwOSQekFyWiA/rtXhLuR5X7w75HeCOq4oymyE=",
-   "module": "sha256-dFt2z16uFynUEMWAF1Obvq32Xz+Nhzp9MesogNitdto=",
-   "pom": "sha256-kxsuQQlsAMGdaMkZkw61yQo1ha5PbdO5CYjDHp7OIHQ="
+  "com/android/tools/build#gradle-api/9.4.0": {
+   "jar": "sha256-erGMPp+I05NrcU6OIQKW7RxFiJppeUXxnZHyKvbh9KQ=",
+   "module": "sha256-RoP4b7I4054Ci1RKosEFlTIQBSuUl+o0MKXkWyxp1GM=",
+   "pom": "sha256-/jSYCjmDOQwpnSsK5y4upUx/F/zJIGJLhiJ76ROtAmQ="
   },
-  "com/android/tools/build#gradle-common-api/9.3.2": {
+  "com/android/tools/build#gradle-common-api/9.4.0": {
    "jar": "sha256-X4zrFzgDdwfRZvebE73gUgJKY/xSuK0RrSy8eA77uNI=",
-   "module": "sha256-fVC0rXrO2H358Il/R3gHdjw1q2v2x0z4YsaAK7GLJIw=",
-   "pom": "sha256-70AHww2/Sa68mo+/W6xfWu6LXRLowTABz8NWIF1jW0A="
+   "module": "sha256-Gr5hQyFZtAPxs4ebtvNjEQRL1uynn5Y1Z3jDNR8dDZ8=",
+   "pom": "sha256-OMZM6MfXd6eymzoR6rO7n7c9EI33QhwkX1JeJx6K4Sc="
   },
-  "com/android/tools/build#gradle-settings-api/9.3.2": {
+  "com/android/tools/build#gradle-settings-api/9.4.0": {
    "jar": "sha256-IoR+ifElKUwwHVHuW2Ab9UGk4MU4MM3P6oMARs3GImc=",
-   "module": "sha256-cSI5cpSnboVK9ibqcj2BoYnvMQlrkmF7Ctwp3on97y8=",
-   "pom": "sha256-hK6jjfrjT7czywXDTLf59kmOiaU39BgeGcVsvUvi1jo="
+   "module": "sha256-FZxgrU3O+m7bi5c/aJ9urCw4i8My0qUo3bCFPHTOIJ4=",
+   "pom": "sha256-rLxzzrVs4ljZp+Rx+RyipZzrzUh93BDCWlVQpxoxZoI="
   },
-  "com/android/tools/build#gradle/9.3.2": {
-   "jar": "sha256-86EARQja6wDEU1vVYgfH7C+VikDXVDRmN55N5ruUeHM=",
-   "module": "sha256-bwWx7jixdXUIy0+z8h+KjQStwpG4MykUtRx017s5hdk=",
-   "pom": "sha256-2or37NsjZdmRDPvZFu+VcYNkjf/lGWgRvjYuo0MDHKQ="
+  "com/android/tools/build#gradle/9.4.0": {
+   "jar": "sha256-YGohNtKR5puhjJshZy/2LeCvZcHrOp9pwOfaakkDSMo=",
+   "module": "sha256-7wjAbYIjgG+Gtr5QvXscZy+YdWpe3bzDF4eS9ujLSHQ=",
+   "pom": "sha256-d5iufv8EUwmZFZSwL/GU37h61YK8p1jIFppIMT/RE0M="
   },
-  "com/android/tools/build#manifest-merger/32.3.2": {
-   "jar": "sha256-41/3qgpLKWYNWLCmZ997VDqoX38d1GKh3SsCGjoXWjA=",
-   "module": "sha256-cYPAkwo8n5xVd6cnJsrC2d85PxqjgXQ/l+uQDWddAOs=",
-   "pom": "sha256-/lcetRGj+PrTVUruUwFC/rxSWx2wV2YWwyKkUk1vHzo="
+  "com/android/tools/build#manifest-merger/32.4.0": {
+   "jar": "sha256-qK3hNSPM8yif20lG/PI4MdLqyK2LIW9jp0hQ1GzcjdQ=",
+   "module": "sha256-WgDNnjgFO4nh/ZUDGO/bO85qSDkxJxBM/dHY411fCVw=",
+   "pom": "sha256-uU7UiT7EnldbeomaUFtIeRluk7q0rGmMKPI8Vv/SjGc="
   },
   "com/android/tools/build/jetifier#jetifier-core/1.0.0-beta10": {
    "jar": "sha256-Jqu0oTkn2QYhacUEyelP6A6a46T3tauIdasAdTapH14=",
@@ -1083,31 +1083,31 @@
    "module": "sha256-NsJVdrGZk982AXBSjMYrckbDd3bWFYFUpnzfj8LVjhM=",
    "pom": "sha256-M7F/OWmJQEpJF0dIVpvI7fTjmmKkKjXOk9ylwOS6CEI="
   },
-  "com/android/tools/ddms#ddmlib/32.3.2": {
-   "jar": "sha256-i8jt8GN6m1IP6/g7ELV/MSDeX18ylcsjLJBGT2XUQxg=",
-   "pom": "sha256-V6kVScb6q63OuGz9GF65vhIc88dK7BFMLedL/57YKUQ="
+  "com/android/tools/ddms#ddmlib/32.4.0": {
+   "jar": "sha256-rXtJ/AfKNB0gX7frF80GEKGM0WeOVba0qGm73uP78OM=",
+   "pom": "sha256-nR9Rb6A60IZjejMu58ErS6beSfYD+tN4j86zeX3eNqc="
   },
-  "com/android/tools/layoutlib#layoutlib-api/32.3.2": {
-   "jar": "sha256-Ek8E66gAM+UIB0igV5cAOoHJBt61t2Zjq8KJ0AmUPoI=",
-   "pom": "sha256-VquDjzEX5MwDIMf7Xg76ZvhjAz8eJk/1+fRGEEIUmFI="
+  "com/android/tools/layoutlib#layoutlib-api/32.4.0": {
+   "jar": "sha256-JNnQh3qVbr1uWGZAFHvGvVLOkE8OardAvgiZJx41RUM=",
+   "pom": "sha256-TJ1l+l5kfJSy8piVbROofWM/FdHjmwfGME5KMXXBCIg="
   },
-  "com/android/tools/lint#lint-model/32.3.2": {
-   "jar": "sha256-26dxnsK6n36AAUfdIftXvmXg7zFaNzVvaHjYEiLoL8Y=",
-   "pom": "sha256-lg5/SNjzW9vQX+d8MbQSkQn4O5dN3tci+jQf5sqNEW4="
+  "com/android/tools/lint#lint-model/32.4.0": {
+   "jar": "sha256-gawfA/OQ8KqDCNOJqLvkI4+b2EP/cFVW9oVk9u4lfPE=",
+   "pom": "sha256-x0X0pXANFahsETibjnxM2YUzM+xDHrdHwU6yD+shi2A="
   },
-  "com/android/tools/lint#lint-typedef-remover/32.3.2": {
+  "com/android/tools/lint#lint-typedef-remover/32.4.0": {
    "jar": "sha256-4oHpCm/8gxgA5kUXvo8bIwpjZ77CJvGwzhqA1Fc96t4=",
-   "pom": "sha256-ebfIweYFYKoTyMExsZ1UI+roIMN5NEUqBSIWb3UXvNE="
+   "pom": "sha256-ZPqY7JoVeFnjKCwBQ4rzpGZvVS9FCwZ3D5Lc1fuVp0Q="
   },
-  "com/android/tools/utp#gradle-work-action-api/32.3.2": {
-   "jar": "sha256-3od3Omd+h/YZx1HDBq9u5zoEp7JuXyBf/yh3KNivSs4=",
-   "module": "sha256-9MRgBQahVm02+xqdJ8GH9JI2nArmcTUjq/9mcVuh1xw=",
-   "pom": "sha256-HYB2KVCfK27TrEFkWvCxkEPIsmJY0Q3FYJUVzf0rhLc="
+  "com/android/tools/utp#gradle-work-action-api/32.4.0": {
+   "jar": "sha256-1HBWbNGp+v/OiPtCnHNcLcKlHQi7YyPKjs+gKmgo0q8=",
+   "module": "sha256-2lUsBCd7nyytYkY1o1BWlcnfRDK9LH3Vj6muv/3cU9s=",
+   "pom": "sha256-+g+12WKQUKTMfcmx2e8KQtvYGsG+AH03PbZC/asMtok="
   }
  },
  "https://plugins.gradle.org/m2": {
-  "com/diffplug/spotless#com.diffplug.spotless.gradle.plugin/8.10.0": {
-   "pom": "sha256-ra/Nlpf+Kp8Avuz6+J2kSLeB9jalyt6qysEtRyplPuE="
+  "com/diffplug/spotless#com.diffplug.spotless.gradle.plugin/8.10.2": {
+   "pom": "sha256-FZGO3WQDFXvZlCCbPs0qEY/ulRkzKETOiokkiC69YB0="
   },
   "io/github/kdroidfilter#plugin/1.15.7": {
    "jar": "sha256-IvPp5/y8+e0Bcyi0Eb7VhDJhnawfX4TcLnDDH8EzPS4=",
@@ -1242,20 +1242,20 @@
    "module": "sha256-IFNqlfL+sr9DBRKMaq7Lb9idxFeYqchfJgK4qAnXUNs=",
    "pom": "sha256-Q1z/VXiZht7arXF/aPuo1UgklHhWLc2EsirU1lZvRAs="
   },
-  "com/diffplug/spotless#spotless-lib-extra/4.10.0": {
+  "com/diffplug/spotless#spotless-lib-extra/4.10.2": {
    "jar": "sha256-qA1noQ+cq1Y/9COWXC6dEN7wcCiHHxzBn+H5jrY/rMQ=",
-   "module": "sha256-T4TFhZ9MzF7yp0I6/7fwHHedZeXUBp1ZsvLiU6y/Ycc=",
-   "pom": "sha256-ioWK1HalFxfvqjbUM4Ohc5jWHz4iChTTTPw2Y/2Q2cU="
+   "module": "sha256-goyEXXK61kjlB1SI3/Pqz8hfln7/6oBrY/J1TjOiAtk=",
+   "pom": "sha256-XVE3WpaIfRYlJPw3OBdhctFFNkpLBDCGgQQZD4aKmWg="
   },
-  "com/diffplug/spotless#spotless-lib/4.10.0": {
-   "jar": "sha256-vzNRv+tuE9okAroygAd7Jo+1abvv9p7y4KqC8kGnH+M=",
-   "module": "sha256-jFGrf+KRC0NLXgzovbGy5BaOb1KpjJNX+WbgYLcCfQg=",
-   "pom": "sha256-wVQykHOJ3haa9MGXBgqliTz0q5W17B/bQMojbPHXhNM="
+  "com/diffplug/spotless#spotless-lib/4.10.2": {
+   "jar": "sha256-gDn7ywFu9ATeLZk5SGw+jlZ9VnJ8KzxhoaXNR14FEis=",
+   "module": "sha256-WIw9W9rV5vgB484/++NL8/eFKG8O+ClgwW5zUqFAOVE=",
+   "pom": "sha256-76R5U3Ncq5EyaDVHI9srlS9WSY109poBVoTEg6aPGzs="
   },
-  "com/diffplug/spotless#spotless-plugin-gradle/8.10.0": {
-   "jar": "sha256-oqP11YHf1YSstguJ891uR7Ek2dD3qUjc1nGb28u70W0=",
-   "module": "sha256-DuukKQzRN9+KmKyKzBHYTvG5zCFEhxtRaiCBSiAm2CM=",
-   "pom": "sha256-mxJJFkhEsRuoHuVUCxUdNiVULdfqqGUVguHzY1w/S3M="
+  "com/diffplug/spotless#spotless-plugin-gradle/8.10.2": {
+   "jar": "sha256-vR1H6Bg4/5QlGzghMxQaBiNDeQFkplidHxuQ1sQgwsk=",
+   "module": "sha256-QjNK5L1Amg3a0uy5xY9JbvWXTZU/DCpFTbqrZFqUbqw=",
+   "pom": "sha256-JMNaxsCLS5pRI8oJ1E74En5uIx93hOBjEQDcfCRYhD4="
   },
   "com/fleeksoft/charset#charset-iosarm64/0.0.8": {
    "module": "sha256-V8Uy9SUZRBEusEMLoGUv6CXHix6R9/eIWjeePvAhVpg=",
@@ -1735,25 +1735,25 @@
   "com/kmpalette/kmpalette-core-iossimulatorarm64/3.1.0/kmpalette-core-iossimulatorarm64-3.1.0": {
    "klib": "sha256-An1SLVfVgJAFRKimIk9H5nOsF4bZH47oPMVR4u8oJPg="
   },
-  "com/materialkolor#material-color-utilities-jvm/5.0.0": {
+  "com/materialkolor#material-color-utilities-jvm/5.0.1": {
    "jar": "sha256-qZeui8vd3FuuygHGTQP41QFKGGrj86f5POmrvuk8f5o=",
-   "module": "sha256-qZEF6vQkrSXcOACgCtJfn9cciiRO8pbhj21gd7ydDR0=",
-   "pom": "sha256-JDqjkDhA9duV6BDb5r3CGdBS7rQ6KMewp3aeRrTF6N8="
+   "module": "sha256-2Id95sbEDOGDL+f+p/RrND5kcSElL+5/T9kUKTb88WM=",
+   "pom": "sha256-VkZy07da2QzZ657vjUicHWsIXzSAM2kyNKDXHgWtrU0="
   },
-  "com/materialkolor#material-color-utilities/5.0.0": {
-   "jar": "sha256-YMJSCQLsJgbyPXNVtIlOrGytlO6cc3cwUOoA01/3B3k=",
-   "module": "sha256-EkYoVmBt3P8PR0bkQraiy19M0hFoRPFkRq/PfnwSxyQ=",
-   "pom": "sha256-iZxmquIY7gRVL36ESa5l6DbXwejfWJlk6+qJpT/+a1E="
+  "com/materialkolor#material-color-utilities/5.0.1": {
+   "jar": "sha256-CxXVUKwYEGqz50jlXFelL/7FOXVU/1K7zdam93D1KDw=",
+   "module": "sha256-mTPXOvEDbADD0N0fhaMfz4rk4Mf9FBuQkXX68t+1yS8=",
+   "pom": "sha256-F1BBy8jGZ6iEgSYrnDIQO6eBMK/K/UU5I7PY4R1/Nf8="
   },
-  "com/materialkolor#material-kolor-jvm/5.0.0": {
-   "jar": "sha256-xO0e4RIdLdoIw5ceZnpoRiRDjKbl0uFT0A0w+FU66bw=",
-   "module": "sha256-r/pVKhFIkSdQAfGvIFjM4vuWUi7NX89QWTq1L4/NmSM=",
-   "pom": "sha256-BCHuWi3XrqVqxDC+CPzAeIo/P7ueunRy6ZJf3lYTvb0="
+  "com/materialkolor#material-kolor-jvm/5.0.1": {
+   "jar": "sha256-/617PXZhgDauIgsSKW1kebbXW2nlC3wizIXFL20e4Y8=",
+   "module": "sha256-KbOD231UjqYTLoYoiSaiVaauk40B+nf1Rbz8vvNuYZI=",
+   "pom": "sha256-4qTwPEP0eBKe1bjtGprXTTovQT4GoRDPInpDEF7oAkE="
   },
-  "com/materialkolor#material-kolor/5.0.0": {
-   "jar": "sha256-w3UYThKmejLRYADiBx2vY+hxO6ZvL/OjdBG98Gj0gOs=",
-   "module": "sha256-d89sODWNf+8BRKrKSNMD4c+M/8GgRESFfow3jhTC5zQ=",
-   "pom": "sha256-dfrRWq97S6GiyFuUgBzSVpMe0R3e92Dx+rOwVbQi0ys="
+  "com/materialkolor#material-kolor/5.0.1": {
+   "jar": "sha256-XV0YfNPdqf9+OLM+NkAYF2rB6o8b733Vi9tQbOmHl6o=",
+   "module": "sha256-unjzI2GJhfumvlkAztR3eEk9M0ViggrjhTi8WtwtoVg=",
+   "pom": "sha256-xOjSuNorAnWufS4eDq5rmLgtLI+1dZ5rzrsH1yT2W9I="
   },
   "com/soywiz/korlibs/kds#kds-iosarm64/4.0.10": {
    "module": "sha256-XdzlG3DSu6IgFcfPbtnY3SXHrvHdOaU6LMFxRUnBaS8=",
@@ -3705,17 +3705,17 @@
    "jar": "sha256-gI+zFm8+Z9rZgRwzECmrFoEkL9Urc1vD8z8oEWf8xy4=",
    "pom": "sha256-utAkGAobRpy9lOXy2xKEG8rFRD2VRWB/Zzz95nfB2HI="
   },
-  "org/bouncycastle#bcpkix-jdk18on/1.79": {
-   "jar": "sha256-NjmiTd+bpLfroGWbRHcOkeuoFkIYiOVx8oWq3v5TLNY=",
-   "pom": "sha256-NeSfQTTeKsMmw6UKJXYsu021bzgC+j9zDMhbZTrQmHs="
+  "org/bouncycastle#bcpkix-jdk18on/1.80.2": {
+   "jar": "sha256-1DusrLVX5+ndbgPwPKViEyFKZGzuWE4sZXsOCw20o/U=",
+   "pom": "sha256-KyXM81mWZJeDvHjCn0d44UDjP3zvOWXD3KwNtUFHQ0A="
   },
-  "org/bouncycastle#bcprov-jdk18on/1.79": {
-   "jar": "sha256-DYHswxJFNrU5vOmqP+liG3+Eyc7jcbY1pbMceLeasdo=",
-   "pom": "sha256-2PGgaxSddG6dmN5U4veqmy62E/s1ymfYrjls6qxmHuQ="
+  "org/bouncycastle#bcprov-jdk18on/1.80.2": {
+   "jar": "sha256-szIn8H3OJk2vGqwueY7xCaSQHzGr7axTY1dG3ZNnnTs=",
+   "pom": "sha256-EqUFpxejvHZH99jt6ndzLJxty1PE32Kju1i3pUIooo8="
   },
-  "org/bouncycastle#bcutil-jdk18on/1.79": {
-   "jar": "sha256-xwuIraWJOMvC8AXUAykFQHi8+hFJ5v/APpJC62qyGDY=",
-   "pom": "sha256-4kwftM8WBUBaaYjp5NbksuH0OT/HOompRSrmJe4xHQI="
+  "org/bouncycastle#bcutil-jdk18on/1.80.2": {
+   "jar": "sha256-vHjTLX/7FB7ifk+3ffBCWdhCyJnn6Or5EvmQ1yU707Q=",
+   "pom": "sha256-Joi+GvSZ1SUJYRTML1HHp6TKI8PScxe3HhjByWvsA9E="
   },
   "org/checkerframework#checker-qual/2.5.8": {
    "pom": "sha256-M6xqDxNBrpZkfH1EZfSqPST+l9Jpe87izq5vyLXvLDw="
@@ -4088,18 +4088,18 @@
   "org/jetbrains/androidx/savedstate/savedstate-compose-uikitsimarm64/1.3.6/savedstate-compose-uikitsimarm64-1.3.6": {
    "klib": "sha256-qwzrPPpNNHAaAwk3meTe6PqBvyqlSpfQ/0X8ZzWB86A="
   },
-  "org/jetbrains/compose#compose-gradle-plugin/1.12.0-rc01": {
-   "jar": "sha256-GLREYvvajisNZ6nEWbeSND71kiBKBjfbnILeBI7govc=",
-   "module": "sha256-tKa/6AaK00f6dtmhhK0BvlkKe2Lv9y8BzKPgl09SAkI=",
-   "pom": "sha256-2tFW80Camhgd7nqgAEgdG5CYyde/KjLQ8EngCa88wWk="
+  "org/jetbrains/compose#compose-gradle-plugin/1.12.0": {
+   "jar": "sha256-9arQfpl+5iaL0jrO6yKsjnuUXBNQRcRCplpwGu7r1Dc=",
+   "module": "sha256-m2E8A2tL/SEQ9vQsRP7N2ia/5F0fLfa3eNfknW2ZS20=",
+   "pom": "sha256-NsrjngL4fuJAe4wCaz5c3aqu3IQgQ2Uu1XLLYkHBvbQ="
   },
   "org/jetbrains/compose#gradle-plugin-internal-jdk-version-probe/1.10.0": {
    "jar": "sha256-xJox16AUlF1BzaY8zpfbvbn+FOPScaTKfalmhKliDTY=",
    "module": "sha256-eoAK9PgqA9hgqpGo/7A7tqcK+1drO5hViYDYrS2PhZ0=",
    "pom": "sha256-L5XgUVmwXnU3x6doAaena/TqatKAlSc1KXtSWvAGtfc="
   },
-  "org/jetbrains/compose#org.jetbrains.compose.gradle.plugin/1.12.0-rc01": {
-   "pom": "sha256-u6sM+jrKKErQtgKwV4njoLqrQUQtsIUcn3DspX5wvvk="
+  "org/jetbrains/compose#org.jetbrains.compose.gradle.plugin/1.12.0": {
+   "pom": "sha256-WKkv0EckV+97q/qPIgLWKw0ZOTzZDCMGvENDeuSgt2A="
   },
   "org/jetbrains/compose/animation#animation-core-desktop/1.10.0": {
    "module": "sha256-LfYlAI/0oZQVU5lSH/slEwODLHlOB8vSro9mh9wMYRE=",
@@ -4110,31 +4110,31 @@
    "module": "sha256-WudDzo3osmZZ0YvBaFZQA9UBfCm3jCKDZR6hYO4fR80=",
    "pom": "sha256-MtID6VdKp0VLUPvhCsZeWrpIIYu+E1FmCCZMEzCs/qs="
   },
+  "org/jetbrains/compose/animation#animation-core-desktop/1.12.0": {
+   "jar": "sha256-2Yi2t9hnFGglqdo44VIvxQWAqhSYarIqi3JPzc7xeHU=",
+   "module": "sha256-fDlzLX6/uIKboTyVOvGAvgAp41ywtoYyoJc34kq9ZHU=",
+   "pom": "sha256-MzFDl3jak7ZpBw0kcwts3DMcT5X+LS8kG6/cMg2HMRk="
+  },
   "org/jetbrains/compose/animation#animation-core-desktop/1.12.0-beta01": {
    "module": "sha256-Rph/TL1iXppweU70V5TDaS6KL6xOrxzJOSa9jg/t1i0=",
    "pom": "sha256-cWWFXBJR8MnoSRECCH5K54CALp31g6XJDfHx5AmDN7E="
   },
-  "org/jetbrains/compose/animation#animation-core-desktop/1.12.0-rc01": {
-   "jar": "sha256-2Yi2t9hnFGglqdo44VIvxQWAqhSYarIqi3JPzc7xeHU=",
-   "module": "sha256-QPGRpUd5xJEWCs8jQ3i3cZI/hy5UCi7rsxT4B9tZ6sc=",
-   "pom": "sha256-fSA2qV61/hSSZPNLpfMihborRRi4BV9wFQmtRJvCFkM="
-  },
   "org/jetbrains/compose/animation#animation-core-desktop/1.8.2": {
    "module": "sha256-qxOVOtDhVv+Au9EXooS4EVYN46LMXQKvjWGDKM5xbIg=",
    "pom": "sha256-5BZ9JA37PUEKkRee2wCWUkkSqkdZLOk/SqbirF0g6uY="
   },
-  "org/jetbrains/compose/animation#animation-core-iosarm64/1.12.0-rc01": {
-   "module": "sha256-2l2wFYqk8bBeVRPBlium/u9ceczm90geh+nwIHRwevQ=",
-   "pom": "sha256-h/NWoL1ljJjRhEantDWMDY9KHPOP6aN3OZ7aYGaOJ3o="
+  "org/jetbrains/compose/animation#animation-core-iosarm64/1.12.0": {
+   "module": "sha256-2oBGbOQO79YDzpU5zEYA/az9uq9MKLacydA6/3g+vyM=",
+   "pom": "sha256-irUfEkMBEANIE0OKaTYmL2RnalaTjNT+2FJ/KMRGx/E="
   },
-  "org/jetbrains/compose/animation#animation-core-iosarm64/1.12.0-rc01/metadata": {
+  "org/jetbrains/compose/animation#animation-core-iosarm64/1.12.0/metadata": {
    "jar": "sha256-uLqqIXgdZEs68U8Dl2gGyiShRFON+O2khr6RE71PFKI="
   },
-  "org/jetbrains/compose/animation#animation-core-iossimulatorarm64/1.12.0-rc01": {
-   "module": "sha256-l1VJO2HicW8sWy/Ylbfpq0wLqphsdh5NRwoBjxNPwH0=",
-   "pom": "sha256-hX6KOxzw/IpNCvtYbXTRytEuvFrk6eEO6Rel25z2WN8="
+  "org/jetbrains/compose/animation#animation-core-iossimulatorarm64/1.12.0": {
+   "module": "sha256-tNYd4bOztEaWUxRceO19v02rs6mFJRxG/QAFi9jN7kg=",
+   "pom": "sha256-mZCc/zDxKrf33Vg8Os+9H5pz66S89NwcvNPegWHLHfc="
   },
-  "org/jetbrains/compose/animation#animation-core-iossimulatorarm64/1.12.0-rc01/metadata": {
+  "org/jetbrains/compose/animation#animation-core-iossimulatorarm64/1.12.0/metadata": {
    "jar": "sha256-uLqqIXgdZEs68U8Dl2gGyiShRFON+O2khr6RE71PFKI="
   },
   "org/jetbrains/compose/animation#animation-core-uikitarm64/1.8.2": {
@@ -4153,15 +4153,15 @@
    "module": "sha256-0m08JhoRUO1MBv+iwrtBbZDNdlFtYx8QY1k/3HG4JEA=",
    "pom": "sha256-non1Hu5lhJ7xUtA7bLlOagLIZqgpRwxPmn5/WXhIcB0="
   },
+  "org/jetbrains/compose/animation#animation-core/1.12.0": {
+   "jar": "sha256-hWAww02ErbD+6mUe9V0FMgOuvSANvbgZKBXFATExYzY=",
+   "module": "sha256-ZNCqPidqf17oKvDBy+mGku+MrgU7KCOhduBY6nzJdnk=",
+   "pom": "sha256-Zt3g0waSVBjuLkalTk0uZUVLpGuaML22qnUJ+NBDi8g="
+  },
   "org/jetbrains/compose/animation#animation-core/1.12.0-beta01": {
    "module": "sha256-UjXClMvph99Nuij0S8HfZY8R42FNTf/vsoSAN3xmOHg=",
    "pom": "sha256-MSxoDMiKNSbVmM/XK49Ic7rEv+sCyCrGxkgIIpEecpM="
   },
-  "org/jetbrains/compose/animation#animation-core/1.12.0-rc01": {
-   "jar": "sha256-hWAww02ErbD+6mUe9V0FMgOuvSANvbgZKBXFATExYzY=",
-   "module": "sha256-BsHebi78CiAVicTgoseKm2z3GiiNZc1dzHdY5q/A+xo=",
-   "pom": "sha256-pq/crXtArgowbBh49juiV4qQ7AiylXUfgBSWmnrEpZ0="
-  },
   "org/jetbrains/compose/animation#animation-core/1.8.2": {
    "module": "sha256-tRGby7/TKMDcD8yKRynXk6g3vz4naSP1bRCtvifGSMk=",
    "pom": "sha256-RSX5/0gQEwHIPf84HI+Hre+IYuIAdmLUQwgDBG8tOkA="
@@ -4175,27 +4175,27 @@
    "module": "sha256-DEoL9Is7hj1v8jzT73kS97SpqHb3F3TPwiQKJ1YxKrg=",
    "pom": "sha256-o95ZtfTcd97jt5+shtFQ9gDiLORGcjj7WCIpX4UWKV8="
   },
-  "org/jetbrains/compose/animation#animation-desktop/1.12.0-rc01": {
+  "org/jetbrains/compose/animation#animation-desktop/1.12.0": {
    "jar": "sha256-BMCtsZYYUmcXPO9QZYo62ymHpPoDKHM8po8CkyToagk=",
-   "module": "sha256-44m/Oj3sVftEFu9aseQRoZ0lGSZb8Z4yIuy55Tm3Sf0=",
-   "pom": "sha256-o1dxJ6/7papUA9kIvwibRECgagtNXjldh/vdqN24pNs="
+   "module": "sha256-v/+hjw/jS5jOY+bwcgz9fnpT0r9+RQNk2AR6OdEJHLQ=",
+   "pom": "sha256-NHLwfo9HcZtDZZFPCySuWijB6PuTw6sdq1dea0K+s1k="
   },
   "org/jetbrains/compose/animation#animation-desktop/1.8.2": {
    "module": "sha256-vPH6Ul9Vl5pujum2UCMjOhSnfrY/4byJQwiTZTJm2I0=",
    "pom": "sha256-nef9zQzxwa0CmSS0INRqCxyz60RYwq8QhKxPs0+bv60="
   },
-  "org/jetbrains/compose/animation#animation-iosarm64/1.12.0-rc01": {
-   "module": "sha256-Vm9xe2a4G6su7R0nXXxMNofiU2BG1kteTaRKzIrbVBE=",
-   "pom": "sha256-WgDnGrhgYjfCnlPJqcneNmmt1pMyqRddXbofr5ycT1Q="
+  "org/jetbrains/compose/animation#animation-iosarm64/1.12.0": {
+   "module": "sha256-p+g7VVc8IEPc2SGsqJzWYutM4nSOUoPSIwsGtdN6fpE=",
+   "pom": "sha256-0VUUbTshB7Y3BvSMW3qHLBslDJ/Wy+5Sal2qpOf8LeY="
   },
-  "org/jetbrains/compose/animation#animation-iosarm64/1.12.0-rc01/metadata": {
+  "org/jetbrains/compose/animation#animation-iosarm64/1.12.0/metadata": {
    "jar": "sha256-GTHFdZLgybJz3iLWu/LtLk+X73rUCSVjn+MyVerP4v0="
   },
-  "org/jetbrains/compose/animation#animation-iossimulatorarm64/1.12.0-rc01": {
-   "module": "sha256-S8XxdSHCfi/vAp8Zp4CG3yC/kahjsqWl6hCq3j5e3Zc=",
-   "pom": "sha256-Vkgo7nkdxz92QgCUryRU1SA4bN0y6Nd98O9eY3tjwEU="
+  "org/jetbrains/compose/animation#animation-iossimulatorarm64/1.12.0": {
+   "module": "sha256-0glQDrUQTXY2H9P8aJiVYXnsj6orQde8mn0n1d54Po4=",
+   "pom": "sha256-+sWbpemY94BFhD/xMyRRRLl/41riuXUZex94dlJBaV0="
   },
-  "org/jetbrains/compose/animation#animation-iossimulatorarm64/1.12.0-rc01/metadata": {
+  "org/jetbrains/compose/animation#animation-iossimulatorarm64/1.12.0/metadata": {
    "jar": "sha256-GTHFdZLgybJz3iLWu/LtLk+X73rUCSVjn+MyVerP4v0="
   },
   "org/jetbrains/compose/animation#animation/1.10.0": {
@@ -4206,29 +4206,29 @@
    "module": "sha256-+iKKI8T5Q7ofGF6xToAI0hWA/nrj9WoC2Vz5+Qt2ScM=",
    "pom": "sha256-31BKS/NoUN9sxyz5OhMh0d0eBh4ye36jKm5YiWP/YzU="
   },
+  "org/jetbrains/compose/animation#animation/1.12.0": {
+   "jar": "sha256-2bXIupRzYi/l6KHGrlYWXh/AFKVX1foyuE+rPh8Trbw=",
+   "module": "sha256-uGsOz1aQUlxtRgZZfyWRomrIyjMyfDbMzn8sh2IXUe0=",
+   "pom": "sha256-ecfR2s56Y1SdgzrWD5ZX5ZDxGamYLE9Y8gP/onhEnc4="
+  },
   "org/jetbrains/compose/animation#animation/1.12.0-beta01": {
    "module": "sha256-ulAXgUxeI6owCHJZRKVCCvJKikD7cJJ7AEwcif01xX8=",
    "pom": "sha256-P5ZN3fZBLtcGUwp7bUfo2BS1dAL+kcMFvbRN+gPo+nk="
   },
-  "org/jetbrains/compose/animation#animation/1.12.0-rc01": {
-   "jar": "sha256-2bXIupRzYi/l6KHGrlYWXh/AFKVX1foyuE+rPh8Trbw=",
-   "module": "sha256-JOXxWqcjOAV3wDAeVOeJwf1KMtHyo+4Vf+VTSu2ePZA=",
-   "pom": "sha256-7Xekod7m2/XE7tYOH/Uhkbk0oWZRqb9A0rg4Sxsd7b8="
-  },
   "org/jetbrains/compose/animation#animation/1.8.2": {
    "module": "sha256-7RvWvOaffnnQdwZqUo1qKbH89/lh8CxTR5HrMl+BRmE=",
    "pom": "sha256-LNRhOg+sfyT5fbtCc3UTyge0NnCNnPgygVt+92XCeCg="
   },
-  "org/jetbrains/compose/animation/animation-core-iosarm64/1.12.0-rc01/animation-core-iosarm64-1.12.0-rc01": {
+  "org/jetbrains/compose/animation/animation-core-iosarm64/1.12.0/animation-core-iosarm64-1.12.0": {
    "klib": "sha256-U9o/7fiOmdKIokliaqEoyi8f6Y3E9EHCp0KXasVzrSw="
   },
-  "org/jetbrains/compose/animation/animation-core-iossimulatorarm64/1.12.0-rc01/animation-core-iossimulatorarm64-1.12.0-rc01": {
+  "org/jetbrains/compose/animation/animation-core-iossimulatorarm64/1.12.0/animation-core-iossimulatorarm64-1.12.0": {
    "klib": "sha256-6KDWD1+eTASRJLmRst7qees4FlQN/8TV7+zYVkA1NzQ="
   },
-  "org/jetbrains/compose/animation/animation-iosarm64/1.12.0-rc01/animation-iosarm64-1.12.0-rc01": {
+  "org/jetbrains/compose/animation/animation-iosarm64/1.12.0/animation-iosarm64-1.12.0": {
    "klib": "sha256-NPMwXo1BS3e0NgIWsO22AjHDsNl0lssYTNO5VCZgunM="
   },
-  "org/jetbrains/compose/animation/animation-iossimulatorarm64/1.12.0-rc01/animation-iossimulatorarm64-1.12.0-rc01": {
+  "org/jetbrains/compose/animation/animation-iossimulatorarm64/1.12.0/animation-iossimulatorarm64-1.12.0": {
    "klib": "sha256-c2ADJBndnPEU8hmX5CXH7pc8y9BDvrDmE8lm1Ev0AS4="
   },
   "org/jetbrains/compose/annotation-internal#annotation/1.10.0": {
@@ -4241,75 +4241,75 @@
    "module": "sha256-C6k3s06FAnNf+ds1y0RpAs8RooVgyGqmSDNlu9/548I=",
    "pom": "sha256-5FdZGCjqC+2jhllNlNsB49nX3XcypgY4eZrlkxzyNqM="
   },
-  "org/jetbrains/compose/components#components-resources-desktop/1.12.0-rc01": {
+  "org/jetbrains/compose/components#components-resources-desktop/1.12.0": {
    "jar": "sha256-nVrQfQgv/8GccoUW6H1R0+Q5wACHzAZ/ghoRbyfosp4=",
-   "module": "sha256-6oiFn41zofN8bVOGx/8DKrt1rluxhpDigfNv+En/3f4=",
-   "pom": "sha256-1kopJHnUJljoyOndovh9NOAamqIEemrOkKVPIW40lrI="
+   "module": "sha256-PJCPbH4VMHUTbA6oisktXtBkmFtMQlRVHN0TEKa5/xU=",
+   "pom": "sha256-+UeYz4QuXsZ8VfGrqCje4fi2bUFKcImwRhk2fFaaR/U="
   },
-  "org/jetbrains/compose/components#components-resources-iosArm64/1.12.0-rc01": {
-   "module": "sha256-dcSwi6UfPynRCMfgHUSmkarBZW+sD9HI00tEUgQNXGg=",
-   "pom": "sha256-Yqjrz1BaohHP9sQfsdeuFUTovZtRlrDafl4G9rWfbW0="
+  "org/jetbrains/compose/components#components-resources-iosArm64/1.12.0": {
+   "module": "sha256-tKNpFFQEMILo5gEb1776Qwbrb2DOZP7op7cXem2rTXs=",
+   "pom": "sha256-n1m+EmuFIPJMLgoN2EHlWS5PcakZ0/llhb+wa6cs8Gc="
   },
-  "org/jetbrains/compose/components#components-resources-iosArm64/1.12.0-rc01/metadata": {
-   "jar": "sha256-0nM7s3AubJhKiV+xNsnkPSfeCiqvWYzA5aRPqbQgADs="
+  "org/jetbrains/compose/components#components-resources-iosArm64/1.12.0/metadata": {
+   "jar": "sha256-n81cuN3xfdlsaNTnbc3lSnNPJexBJMfm+Bec1xdSAwA="
   },
-  "org/jetbrains/compose/components#components-resources-iosSimulatorArm64/1.12.0-rc01": {
-   "module": "sha256-jRsIY8x2FpB4B5kbGBW5Iqau2onYJ6Cyvd4P9UaXECk=",
-   "pom": "sha256-M/sBJp8bTQDxvDh7o9rroPDlkL1c1OxRvHnhKi7WrZA="
+  "org/jetbrains/compose/components#components-resources-iosSimulatorArm64/1.12.0": {
+   "module": "sha256-grISDL6x5XeHEePnXsDa8/ObY0fMHA5XKDYnfHhpsuI=",
+   "pom": "sha256-IZIGe7dTAH9oPSm2knnD7vWKTBnoZ4UoOb+fIc1ug5o="
   },
-  "org/jetbrains/compose/components#components-resources-iosSimulatorArm64/1.12.0-rc01/metadata": {
-   "jar": "sha256-LmcvW0P4imeIjEIkJ7l9fJwe/H1N3M8dd5u0HxPS+HU="
+  "org/jetbrains/compose/components#components-resources-iosSimulatorArm64/1.12.0/metadata": {
+   "jar": "sha256-1ehVI5Zj+BWN8stoiTxMXr4Utx9EtGMAGpZuNu2OVE0="
   },
-  "org/jetbrains/compose/components#components-resources/1.12.0-rc01": {
+  "org/jetbrains/compose/components#components-resources/1.12.0": {
    "jar": "sha256-+o6gv03BQllsOmWHXWELEv7W+JltPxhjzfOdP7vQywg=",
-   "module": "sha256-DWKTTe3tARwehG4Mdp3JQVkD769dKnKsuo5lsZGyZSI=",
-   "pom": "sha256-nLw03/OB6zZzpgZHyUeEvk9Jas/GF1ZrgP/ho6VVRD4="
+   "module": "sha256-lzPgtGSX6oaPZl/e58YKT+40CGUxXvaY9U6I+Yce7uE=",
+   "pom": "sha256-uwn5HGZ+96+JUylvDP9c9Z6dVsrkZjpHa++dDR3dQBQ="
   },
-  "org/jetbrains/compose/components/components-resources-iosArm64/1.12.0-rc01/components-resources-iosArm64-1.12.0-rc01": {
+  "org/jetbrains/compose/components/components-resources-iosArm64/1.12.0/components-resources-iosArm64-1.12.0": {
    "klib": "sha256-4krV0j7YRGDjNAcgKOh/rw5cAfE5RSUsP4lKWbwNvFw="
   },
-  "org/jetbrains/compose/components/components-resources-iosSimulatorArm64/1.12.0-rc01/components-resources-iosSimulatorArm64-1.12.0-rc01": {
+  "org/jetbrains/compose/components/components-resources-iosSimulatorArm64/1.12.0/components-resources-iosSimulatorArm64-1.12.0": {
    "klib": "sha256-ZD/Tr1EVZXHV426bmaL3BsGFbsETMhFiawSTJfRUkww="
   },
-  "org/jetbrains/compose/desktop#desktop-jvm-linux-x64/1.12.0-rc01": {
-   "pom": "sha256-wC52ZNYbmukpR+4VEFJQGZJu+C8I18v0Fnr7V/AmwqU="
+  "org/jetbrains/compose/desktop#desktop-jvm-linux-x64/1.12.0": {
+   "pom": "sha256-WcADAVwoT/4tBaKlsL2AEVVhdNAEB3oxq6nXx59g0oE="
   },
-  "org/jetbrains/compose/desktop#desktop-jvm/1.12.0-rc01": {
+  "org/jetbrains/compose/desktop#desktop-jvm/1.12.0": {
    "jar": "sha256-ra6m7GMEIHEtz9UqNWtGrvYDEpyn92y6IEVpES+oDhw=",
-   "module": "sha256-L7wwRqlvxB/GfkprQcVk54o8dl70qculWBZxumRagX4=",
-   "pom": "sha256-uFp1EPUE7hkIe6ZNy8rexKJiHGSGw/WB6d1h6lXkdII="
+   "module": "sha256-WVpd1lji/3TyPmf0HzlW2XVi3zYe+IcTMB55jA4gSr8=",
+   "pom": "sha256-f1q0Cb/t7XoaZfAUsE4xBO8HfG/5fJa0xqaKr30v31g="
   },
-  "org/jetbrains/compose/desktop#desktop/1.12.0-rc01": {
+  "org/jetbrains/compose/desktop#desktop/1.12.0": {
    "jar": "sha256-FYbciOwaF305iDF3Ini+Y1s/1QUGxOZ4HjJluFmyi8U=",
-   "module": "sha256-j1hC/CKUq32787ptkKPU9sJuqLt98jmGQvOI+sOThhE=",
-   "pom": "sha256-aXuBgOLC7j4Mb1UBqiRzlPcp0GDfxmJCHQSZmDi4nk0="
+   "module": "sha256-ujXZ/qXXhCWjKSvNKOvPwRgtdPoIxzt/vXYbM6P/0DU=",
+   "pom": "sha256-Isupzi3TKsvY1GhBumW7ZJieeP7VbOLCEdm3+yWMwbQ="
   },
   "org/jetbrains/compose/foundation#foundation-desktop/1.10.2": {
    "jar": "sha256-Opt7+ucvGpKoEj0ykLt9f2HZLlzeh3r1Nzw+XCys6ys=",
    "module": "sha256-GtcRJ3IxUcgIKERF6k1V9p70QzHjgZnL6R3L3wqG1VU=",
    "pom": "sha256-SaIiA9UP7LqMhyzyjIQm2MjcsUXA/pyrUdqjXbJNGHY="
   },
+  "org/jetbrains/compose/foundation#foundation-desktop/1.12.0": {
+   "jar": "sha256-F9OfyBgqtGHX71LNmGGLSJ6XCzpIpJs81oRBqCnhMx4=",
+   "module": "sha256-LL6ec3Xe2n7AveQicba7lzukCFa0cPyyUWuLkApgfhw=",
+   "pom": "sha256-c+xgmEm3EZ662nq3Z73x8CcMsqDhCokXG1HRSkF3LRo="
+  },
   "org/jetbrains/compose/foundation#foundation-desktop/1.12.0-beta01": {
    "module": "sha256-0WjpPqO2A7KWO68telm06t7EPhy5ME+4Sga18Ttloc8=",
    "pom": "sha256-bh8LZjBjHF+l60Wd75khISStYcF9jZMokOmiHB+docQ="
   },
-  "org/jetbrains/compose/foundation#foundation-desktop/1.12.0-rc01": {
-   "jar": "sha256-F9OfyBgqtGHX71LNmGGLSJ6XCzpIpJs81oRBqCnhMx4=",
-   "module": "sha256-8dIw6U0Na8OlgZLH86PLOz9j7XxE/qz4dTMmFQd8AiY=",
-   "pom": "sha256-hMczLF6u3VJloHQZ11aa06MjoW8pplqRNnMlVcUAGfc="
-  },
-  "org/jetbrains/compose/foundation#foundation-iosarm64/1.12.0-rc01": {
-   "module": "sha256-gi/uYoBMvOEzLMEmShBgVYoFyi0OT2hN5HYC/F257GA=",
-   "pom": "sha256-OlhTQc16XVVhzcAXkk/ej1g8UkPdawZS8Q5pH+Hf8NA="
+  "org/jetbrains/compose/foundation#foundation-iosarm64/1.12.0": {
+   "module": "sha256-Lb2yFKyaXryl1K2502OaEmrtvazWe7VzNwpW651djbg=",
+   "pom": "sha256-aO8f9pG7sn69Wb4ZCke42YjVIoUHsZn1JUFvSqsMMhQ="
   },
-  "org/jetbrains/compose/foundation#foundation-iosarm64/1.12.0-rc01/metadata": {
+  "org/jetbrains/compose/foundation#foundation-iosarm64/1.12.0/metadata": {
    "jar": "sha256-+47MctHcNL2MaqvY397/C3unb343tmAGxV35XydzKFk="
   },
-  "org/jetbrains/compose/foundation#foundation-iossimulatorarm64/1.12.0-rc01": {
-   "module": "sha256-2RZGEGnhJ7O8NPqaaYDFbIWDI4iQI7LXxGrEhx66c5g=",
-   "pom": "sha256-sReFRX9llQJqO04BRtwJZ8o0Xl82z4Ef63bCHtmBbvk="
+  "org/jetbrains/compose/foundation#foundation-iossimulatorarm64/1.12.0": {
+   "module": "sha256-SBCzhNwmnfuF15UFrP0+vzf6C9539TRCg1E/4EkJvbk=",
+   "pom": "sha256-wdXsq3Z8hLru4DyvZ/ln+asrVBubT0XCuLQIxIM+L9M="
   },
-  "org/jetbrains/compose/foundation#foundation-iossimulatorarm64/1.12.0-rc01/metadata": {
+  "org/jetbrains/compose/foundation#foundation-iossimulatorarm64/1.12.0/metadata": {
    "jar": "sha256-+47MctHcNL2MaqvY397/C3unb343tmAGxV35XydzKFk="
   },
   "org/jetbrains/compose/foundation#foundation-layout-desktop/1.10.2": {
@@ -4317,65 +4317,65 @@
    "module": "sha256-Fam90mZVDBithCo+tNEtM0yW6JMZgxcJiPSYqj9V8bY=",
    "pom": "sha256-gZvxKbJiBFQpL8KMAspBLbAO7gCwGga3JVM+Lnx6jBk="
   },
+  "org/jetbrains/compose/foundation#foundation-layout-desktop/1.12.0": {
+   "jar": "sha256-V7VMEEuunuoOkLsmSH+LZOrQmkc/GzLL7YV5CE9IXns=",
+   "module": "sha256-+GryM9Ia/afYyUmaX8Ure/C/TsFVo+euPj8KHUszM1Y=",
+   "pom": "sha256-yltG/+ySt6PJBUoR4XexCYSChJzRkpvYjh3aoMMcFnI="
+  },
   "org/jetbrains/compose/foundation#foundation-layout-desktop/1.12.0-beta01": {
    "module": "sha256-pjOF4Z6L3JjB2V6Ovs6fYSd/erhFpjf7aTGEQQDorww=",
    "pom": "sha256-r51GM5B0KNs/wJTV8YrAH9hI/doadraNuJxQ8aKRzRk="
   },
-  "org/jetbrains/compose/foundation#foundation-layout-desktop/1.12.0-rc01": {
-   "jar": "sha256-V7VMEEuunuoOkLsmSH+LZOrQmkc/GzLL7YV5CE9IXns=",
-   "module": "sha256-/FpcmpO866WyxfM2hpJ4yqP5H9/5wUv9b6qa4avibDk=",
-   "pom": "sha256-b3wtbDEyI7lZxchskQ06FzM2Hldj84U89YwU1N8j2FU="
+  "org/jetbrains/compose/foundation#foundation-layout-iosarm64/1.12.0": {
+   "module": "sha256-8/4BvHeXrrwDeuN3JJg2kitpeLEzwOxSki3rQvJbfgM=",
+   "pom": "sha256-3uCz8LRuJsNt73S0NVpvzwHOcVv/WKtRv8YrPC6+vv0="
   },
-  "org/jetbrains/compose/foundation#foundation-layout-iosarm64/1.12.0-rc01": {
-   "module": "sha256-M+7IAnTFh9JAMRfVKaXNz6lwtwYJbtxHZoP557lWeJ0=",
-   "pom": "sha256-X97mKnyVAB71qWL3CAxlXbuNf3SCAXklS3G6PLUL60w="
-  },
-  "org/jetbrains/compose/foundation#foundation-layout-iosarm64/1.12.0-rc01/metadata": {
+  "org/jetbrains/compose/foundation#foundation-layout-iosarm64/1.12.0/metadata": {
    "jar": "sha256-VNDK0uBpHdGYy9AcpSc1NGWDSAw3saYH9Plj3yXIFew="
   },
-  "org/jetbrains/compose/foundation#foundation-layout-iossimulatorarm64/1.12.0-rc01": {
-   "module": "sha256-25RYGNSfO61SM/bk7a5+Tf07C+FXA3u7Okvj/zyI6r8=",
-   "pom": "sha256-/SQXGEjwzY0LWJtlay3lzzvnzL2qUSdKdl1UT3lESKA="
+  "org/jetbrains/compose/foundation#foundation-layout-iossimulatorarm64/1.12.0": {
+   "module": "sha256-bU1m/Ntn68UU6G+J67j1Cbpulaf2dbEI70cO3IDnJnY=",
+   "pom": "sha256-Wz2IETlRcKU7/Qt2swcCTx9PmWIPRb+yYAnQ44uD2/A="
   },
-  "org/jetbrains/compose/foundation#foundation-layout-iossimulatorarm64/1.12.0-rc01/metadata": {
+  "org/jetbrains/compose/foundation#foundation-layout-iossimulatorarm64/1.12.0/metadata": {
    "jar": "sha256-VNDK0uBpHdGYy9AcpSc1NGWDSAw3saYH9Plj3yXIFew="
   },
   "org/jetbrains/compose/foundation#foundation-layout/1.10.2": {
    "module": "sha256-z9jjcq0V1Wccv6bOg9DEDDiceJUNIZ66hYYRSrBXzig=",
    "pom": "sha256-QEqj1YahXNZU8q4eA8zTRILYl3kpFJOjmRRlBLpCfko="
   },
+  "org/jetbrains/compose/foundation#foundation-layout/1.12.0": {
+   "jar": "sha256-7vah94vi86YyT3HpLUOW2/RaaTKKIiSUqf2Qj5J3Kzo=",
+   "module": "sha256-4Q6LXy4fMfFbVvIfq+BmeYmfUwBjTGNCuRqpw1ufjXM=",
+   "pom": "sha256-uJSJTTaB2NVwr8GvTxA3VJS0OvGGozmXZmEKuwIzpLY="
+  },
   "org/jetbrains/compose/foundation#foundation-layout/1.12.0-beta01": {
    "module": "sha256-NEBGaZgZCwkMu6/5vsjgPcLu7k24BzooUhRZof5VIGE=",
    "pom": "sha256-FD3fSVUx1ispchkn1o1R6xkUSYPnJ+53UQ2BIg+7+Wo="
   },
-  "org/jetbrains/compose/foundation#foundation-layout/1.12.0-rc01": {
-   "jar": "sha256-7vah94vi86YyT3HpLUOW2/RaaTKKIiSUqf2Qj5J3Kzo=",
-   "module": "sha256-TWDpSreZB7uBA6BKTIRFlXK5K3t/lqtncdameWzHXrQ=",
-   "pom": "sha256-OslnYmwXaJ4nx6UVtSVmRRJnfh6lNTzUc78jDcRYEGs="
-  },
   "org/jetbrains/compose/foundation#foundation/1.10.2": {
    "module": "sha256-Smr5jULzXCALfuumMz1YBIrS/Y6tmWt6lPRe9Y99rZg=",
    "pom": "sha256-12Fnv8j9fjSfHMX3nIkDC39Q0rbQWIKhKTsTBKBvmtQ="
   },
+  "org/jetbrains/compose/foundation#foundation/1.12.0": {
+   "jar": "sha256-3KinopzOW9jNgUsvpDPgF1fqwMRVSMMAAB52dWn2U2g=",
+   "module": "sha256-4QS4UpojxfGhx6qaIxc5yo96uNz7l7gxF3Fns1fZk/o=",
+   "pom": "sha256-KGZfdVewOZNJzhb+5tXngbUhJWUJnfIMi+AY1jklTQk="
+  },
   "org/jetbrains/compose/foundation#foundation/1.12.0-beta01": {
    "module": "sha256-rDHX0W1aWSsRZMlyFgWcEdIYrpcAMvrXb56Rs1cZ3pE=",
    "pom": "sha256-qNVdTiO5tH5XLRC5LHVfnIXHpleKnYRlgJ2ev4YV6pw="
   },
-  "org/jetbrains/compose/foundation#foundation/1.12.0-rc01": {
-   "jar": "sha256-3KinopzOW9jNgUsvpDPgF1fqwMRVSMMAAB52dWn2U2g=",
-   "module": "sha256-vWDiuPfN+gw5F0s5tnqc6xIS+5KmXC7FmGp+knkyr98=",
-   "pom": "sha256-Pe9GLxzRnyfqWxZZ5wj0A+PNS8uRJD1B8jw0kC+tAsk="
-  },
-  "org/jetbrains/compose/foundation/foundation-iosarm64/1.12.0-rc01/foundation-iosarm64-1.12.0-rc01": {
+  "org/jetbrains/compose/foundation/foundation-iosarm64/1.12.0/foundation-iosarm64-1.12.0": {
    "klib": "sha256-hnv+dun0YtcVnUzBF4QKDRYNfjMs7iWSxYDQiaYjUjM="
   },
-  "org/jetbrains/compose/foundation/foundation-iossimulatorarm64/1.12.0-rc01/foundation-iossimulatorarm64-1.12.0-rc01": {
+  "org/jetbrains/compose/foundation/foundation-iossimulatorarm64/1.12.0/foundation-iossimulatorarm64-1.12.0": {
    "klib": "sha256-tavXlmQEbb0fNJh4TeLH9v+YwBieLTrWtdgdx7/qztw="
   },
-  "org/jetbrains/compose/foundation/foundation-layout-iosarm64/1.12.0-rc01/foundation-layout-iosarm64-1.12.0-rc01": {
+  "org/jetbrains/compose/foundation/foundation-layout-iosarm64/1.12.0/foundation-layout-iosarm64-1.12.0": {
    "klib": "sha256-+Jar7qyZzfxVvQVx5Ldd0fUUsuRrAgEyvO6tedRaarI="
   },
-  "org/jetbrains/compose/foundation/foundation-layout-iossimulatorarm64/1.12.0-rc01/foundation-layout-iossimulatorarm64-1.12.0-rc01": {
+  "org/jetbrains/compose/foundation/foundation-layout-iossimulatorarm64/1.12.0/foundation-layout-iossimulatorarm64-1.12.0": {
    "klib": "sha256-Jdr35FoS4uEZw5pLbgTPuqxvy+nxgoIhybYUkRQvKdc="
   },
   "org/jetbrains/compose/hot-reload#hot-reload-annotations-jvm/1.2.0": {
@@ -4428,10 +4428,10 @@
    "module": "sha256-nmudX05fD2FLZCe/DCxhPHGFB5iFCTfF3cHntsEzhT4=",
    "pom": "sha256-f9znrEgz78W88ZBXQFJwlaFf3PPPOQ0MsFaBrMDd5sc="
   },
-  "org/jetbrains/compose/material#material-desktop/1.12.0-rc01": {
+  "org/jetbrains/compose/material#material-desktop/1.12.0": {
    "jar": "sha256-DB3Tl7RafNgwI03fMNJTtYYlnnJqXNgWzKLnkRmkf6I=",
-   "module": "sha256-fx1RBtZ9K5syQyTXkT0wWqvJr4oEYEQQ76AuUJUV55Y=",
-   "pom": "sha256-1pZTUKUa1Ei3ZjaHmXiaV02jy2coMeP01gyGBJ+PhKY="
+   "module": "sha256-jGPbcHwdj62OLi7cG4S5mazeD/T16dj/EdQ7F5gUJgQ=",
+   "pom": "sha256-VYNYgnZaJtDFLpxJB26oDIvac0Bx7FfsedKBwOLDcKQ="
   },
   "org/jetbrains/compose/material#material-icons-core-desktop/1.5.12": {
    "jar": "sha256-7jqTNDei3XlJ4NnFcTh8wpdtYaen9ZhJDblUVu2P8B8=",
@@ -4457,16 +4457,16 @@
    "module": "sha256-Wq4w90BYBhKzBM6uXKPbPbjPuluin8kouBwtBek9mRI=",
    "pom": "sha256-BkwQeC12ZYVL955idKrelmMbulsw1ZjWbNgpbotsN84="
   },
+  "org/jetbrains/compose/material#material-ripple-desktop/1.12.0": {
+   "jar": "sha256-BqxypfV7LnJOoSnvvHGXOiep4c7rf1aCgdyw0e9ESP0=",
+   "module": "sha256-6NeLr4jmEsa10zAnVswKrHIoolReAsVgqIx/xBZ4RZc=",
+   "pom": "sha256-qipw4gNTKSRSKMhRtE+5ekWHw1X0aCVRtsqR6ahsk4I="
+  },
   "org/jetbrains/compose/material#material-ripple-desktop/1.12.0-beta01": {
    "jar": "sha256-BqxypfV7LnJOoSnvvHGXOiep4c7rf1aCgdyw0e9ESP0=",
    "module": "sha256-ihekSQIUm1I1ZRbxt4Ve+bmRtS5KsZJCdmxvJpgLxtg=",
    "pom": "sha256-moAEr4TjtQbC0bnnqPOeounvYlwKWAzOpDWrgVmZm1E="
   },
-  "org/jetbrains/compose/material#material-ripple-desktop/1.12.0-rc01": {
-   "jar": "sha256-BqxypfV7LnJOoSnvvHGXOiep4c7rf1aCgdyw0e9ESP0=",
-   "module": "sha256-7Ou2IgxXpLKNGZbpel1ehpT6LXaaYAQ14Kov6IRy1N8=",
-   "pom": "sha256-9C4uQWD4iguf0VDFbC4ehAQOCeOBNbcedlLhWh5gQ2k="
-  },
   "org/jetbrains/compose/material#material-ripple-desktop/1.5.12": {
    "jar": "sha256-alADYML/sY6CmLKPuRJwoFyyQ8X1CUf1dOZc+Nk9Jok=",
    "module": "sha256-8hvvfxINj2loiao1E3FnKQyCqNBuXCV6eceraF+psC0=",
@@ -4486,25 +4486,25 @@
   "org/jetbrains/compose/material#material-ripple-uikitsimarm64/1.5.12/metadata": {
    "jar": "sha256-DIRyAHJKKRM2IxF9g4G3Ydt5ppIisYwbYUvgM9lAoFQ="
   },
+  "org/jetbrains/compose/material#material-ripple/1.12.0": {
+   "jar": "sha256-s/2P36bIzBZQaYimOK9jnMi3my2DabSUYKSHU+aMuRk=",
+   "module": "sha256-Hw6QDjDWu6b4GM8o6EoxikJjyHJqPsGgCxJkULSiLII=",
+   "pom": "sha256-mBSB31+ITXEGK0zcUcirPR9ecN5jCzkwycgA+KcZfUE="
+  },
   "org/jetbrains/compose/material#material-ripple/1.12.0-beta01": {
    "jar": "sha256-s/2P36bIzBZQaYimOK9jnMi3my2DabSUYKSHU+aMuRk=",
    "module": "sha256-GgBmeKLPSpdGfXommv8BGbGuLnMnYhOcPTRb8v4p5Fo=",
    "pom": "sha256-kVWgu/MfSK5IRDowYVYEWdIyrjOhBM1XJTWCvHI2gpM="
   },
-  "org/jetbrains/compose/material#material-ripple/1.12.0-rc01": {
-   "jar": "sha256-s/2P36bIzBZQaYimOK9jnMi3my2DabSUYKSHU+aMuRk=",
-   "module": "sha256-w6mpZU/L4KWmAUNWJhiS88WLS4QQAVeSTZyLj7gRe2o=",
-   "pom": "sha256-rOD4viaEc8mkdITT8Fi8sidAGt9xgXJrxrzMEe6iTnU="
-  },
   "org/jetbrains/compose/material#material-ripple/1.5.12": {
    "jar": "sha256-Y5HHORvwp+3X+QTKYiejB1F8csO7/KkuAANJ3RQhgQ8=",
    "module": "sha256-tlOm3j7g82ISgi0YtWTQ64tKb/bTh46FsOaxYTOoBUE=",
    "pom": "sha256-p9j9rHGRd39PxygiOT7GNytZstNv3WOf+8lAFtWnDaw="
   },
-  "org/jetbrains/compose/material#material/1.12.0-rc01": {
+  "org/jetbrains/compose/material#material/1.12.0": {
    "jar": "sha256-3PFkEq/mObT6V9adUaX8I4P5IyJz6DYcwHl/e9MDKEo=",
-   "module": "sha256-5FKOwx+SfKFGYqaVtC+T2zDyUJ7YGAWSMGE8gofYggA=",
-   "pom": "sha256-ZSb5BedcIM/B2md+cOKuQyc7ifsIlLBO5NK0YvtABwU="
+   "module": "sha256-wbr4lLUWxqSo2tFyx1qTvxRAfUI5rOgymTRWJWwohdw=",
+   "pom": "sha256-1yOwRG4NCF0JRW9TSndMCF1/7hVu1zEkLrxrBadyv8U="
   },
   "org/jetbrains/compose/material/material-icons-core-uikitarm64/1.5.12/material-icons-core-uikitarm64-1.5.12": {
    "klib": "sha256-NOvePnjK+UlqeCnfFhBFH8BySQh9sgjGtCV3VYg+sjM="
@@ -4547,11 +4547,19 @@
    "module": "sha256-H7bNE9j6zGA/kWvap3mraIl1Zv6QRbYSPFNFGtYvmIs=",
    "pom": "sha256-LljwevbeG5NpOv871F53XdYL1+8SWQxCMCM52TUqeuM="
   },
+  "org/jetbrains/compose/material3#material3-window-size-class-desktop/1.9.0": {
+   "module": "sha256-Dw2e+OGQcrcTxEoxFvKmjLni3v5CAi5YqgR6OE2iYtA=",
+   "pom": "sha256-sEJTXJeaMudgRf54ZOBGslR8Wx01MbtVMG+vheYJGZc="
+  },
   "org/jetbrains/compose/material3#material3-window-size-class/1.12.0-alpha03": {
    "jar": "sha256-sN9PQU5gPNBzS9v8TaT7sx6z12QPEgrYbBizaC5tmj0=",
    "module": "sha256-0jRUM93JzwIY99XaOXnKhKiFe/dWroRKdcDQaKBu57k=",
    "pom": "sha256-+OhR7KDGkLuOyt9luDpEwcGGcCjvhcJKCuSyCVtVEHM="
   },
+  "org/jetbrains/compose/material3#material3-window-size-class/1.9.0": {
+   "module": "sha256-sN1j2FHQRRRxildclAPMXz+A7qVfnIyX+I+7tlYeaQ8=",
+   "pom": "sha256-gIhqZZEWv/fvkx96bNC3s3SmF9VAPBduA5JG9k536dE="
+  },
   "org/jetbrains/compose/material3#material3/1.12.0-alpha03": {
    "jar": "sha256-GeB4VioaUIRiKt+UgmH5++0F9814PzrmPsn5oqaeLFg=",
    "module": "sha256-BwRodclMc8XmOG+IQDKuPREGzK5pd7pP9v057jxjk6M=",
@@ -4572,387 +4580,387 @@
    "module": "sha256-oaKNowIUkoW1jRVCJP1QXiop6FNh8/u91dWHgns7wS8=",
    "pom": "sha256-jZnPVbQT89n+PiMDcnTfkr02QqHc4YuMc4YmD6ZeC3w="
   },
+  "org/jetbrains/compose/runtime#runtime-desktop/1.12.0": {
+   "jar": "sha256-mkD7msm5ihsti+Uc5X289zPnaPoGqeSFmhd1y1K/aAY=",
+   "module": "sha256-xk18vgZmy1KdIBsdlCWl926O7TVhweG9IM9uh2qQt8k=",
+   "pom": "sha256-fHIXgoco1xFyk1iQSCL35cSmMgB6zgFy0w1L9ZR5aAA="
+  },
   "org/jetbrains/compose/runtime#runtime-desktop/1.12.0-beta01": {
    "module": "sha256-VN/axM8YPGpjtg6jcT4RNnlGqcsET4QH+yHNdA8/7OM=",
    "pom": "sha256-5uRZg/PpGIa2P1BLiM/VdiZdp6yzR/VyZ149sKVXGTY="
   },
-  "org/jetbrains/compose/runtime#runtime-desktop/1.12.0-rc01": {
-   "jar": "sha256-mkD7msm5ihsti+Uc5X289zPnaPoGqeSFmhd1y1K/aAY=",
-   "module": "sha256-5LpQr8092C6xSfPyzDWj0/gaRPs5RvZJ693D8izUrS4=",
-   "pom": "sha256-6g72B89XTtznQKzUA9PmiIAEZYixJO9/5zbcE61ZJ9k="
-  },
-  "org/jetbrains/compose/runtime#runtime-iosarm64/1.12.0-rc01": {
-   "module": "sha256-3029lxWQ+/106fdW4JjAgLYurBJZ6zvC8Z81LnLpUxk=",
-   "pom": "sha256-R7RvtnKyDWvoDwHr2mv1Ac85Dkvt/E83CEqgDqoyb34="
+  "org/jetbrains/compose/runtime#runtime-iosarm64/1.12.0": {
+   "module": "sha256-Hg12SKAfXhYb5krqLK8azr954ABH04NaubWwzAyeaYE=",
+   "pom": "sha256-H41BaxmcTbmCRX5YZtaiqviFfTh20aXiUOw0lnXfniM="
   },
-  "org/jetbrains/compose/runtime#runtime-iosarm64/1.12.0-rc01/metadata": {
+  "org/jetbrains/compose/runtime#runtime-iosarm64/1.12.0/metadata": {
    "jar": "sha256-sQKT/tQYRAuhK0kuDkLKqhCWWBM0tLUG2uMZ+XErqG4="
   },
-  "org/jetbrains/compose/runtime#runtime-iossimulatorarm64/1.12.0-rc01": {
-   "module": "sha256-C7dA6sXad806boSw16gg2iPEwAXDdl1NXud3Hr57Unw=",
-   "pom": "sha256-tOsm+61gghfa5lP27THTnVjCC6b1+vAiPtxmfvYUbZs="
+  "org/jetbrains/compose/runtime#runtime-iossimulatorarm64/1.12.0": {
+   "module": "sha256-8rBUDhJIJtGSa4in9Cz0waG0qA8tLks1AF32LwaLXf4=",
+   "pom": "sha256-MFmqmAYd2GLyVSav02aCLxgEDA8gwgnOIYFxqHhPZnc="
   },
-  "org/jetbrains/compose/runtime#runtime-iossimulatorarm64/1.12.0-rc01/metadata": {
+  "org/jetbrains/compose/runtime#runtime-iossimulatorarm64/1.12.0/metadata": {
    "jar": "sha256-sQKT/tQYRAuhK0kuDkLKqhCWWBM0tLUG2uMZ+XErqG4="
   },
   "org/jetbrains/compose/runtime#runtime-saveable-desktop/1.10.0": {
    "module": "sha256-4y7c2cx6vAe/yA/F67aDp5uA2NhdRcWJUM7FvL8EZyU=",
    "pom": "sha256-7OTe747w7AS3p5VdQi8LOGFoId6ExWq+USc6xq3BcI8="
   },
-  "org/jetbrains/compose/runtime#runtime-saveable-desktop/1.12.0-rc01": {
+  "org/jetbrains/compose/runtime#runtime-saveable-desktop/1.12.0": {
    "jar": "sha256-2Blz3O0iPWrqe/n21OrShUlMZW6gA7WQcrq+/SVHDHs=",
-   "module": "sha256-TgcNGG0MBQcq6huihq6I/3CseSisVCmzbGcpOyN2BfM=",
-   "pom": "sha256-Y7CZwZ0Fj04Zy1k/KEp1v9zA37n6Sj9esCX8Cd8kDUI="
+   "module": "sha256-/PQhLsFpRK3lQRQ9I8pSXgSpDYSrrB78atM9gXfcVoc=",
+   "pom": "sha256-v2ncefGd2aaBZYTsEYB7ldrJ1IUVZtW9tNFV7QDkvfo="
   },
-  "org/jetbrains/compose/runtime#runtime-saveable-iosarm64/1.12.0-rc01": {
-   "module": "sha256-6OB9xc6oxvAKzm9l0SKDo6cy9bbh8pUyupe8RedimmY=",
-   "pom": "sha256-K8Mw88LDP7/Ltd/cI3RNlPLms7cm2Q/0N/J68fmuZm8="
+  "org/jetbrains/compose/runtime#runtime-saveable-iosarm64/1.12.0": {
+   "module": "sha256-rGIQpDZXzQSQZsASin/Bl57Yad5V70SW2axpOLB3MI4=",
+   "pom": "sha256-nLVVx/ACFX21wp4ObfFwhRhdFq974EikGFhldOKljm0="
   },
-  "org/jetbrains/compose/runtime#runtime-saveable-iosarm64/1.12.0-rc01/metadata": {
+  "org/jetbrains/compose/runtime#runtime-saveable-iosarm64/1.12.0/metadata": {
    "jar": "sha256-GxtOEc7ORj17jjxMrr6Tk4pDcrZEK+YzZa5LwXuEwRk="
   },
-  "org/jetbrains/compose/runtime#runtime-saveable-iossimulatorarm64/1.12.0-rc01": {
-   "module": "sha256-2SlQ6L+2QYipBj4tIrn7pSf/cH5WGEF0USAruSqX0CA=",
-   "pom": "sha256-+BCVdUuSMrpZeW47nEsZLmz29+HiR2ms/AlQbJlK1LQ="
+  "org/jetbrains/compose/runtime#runtime-saveable-iossimulatorarm64/1.12.0": {
+   "module": "sha256-IhbdAImuZ+jS5CRx/dleDQgGjaNPCXdAxmmfMh2IRA8=",
+   "pom": "sha256-Gj5G/fBVUyC3bfiXyFakqOLxHcD9lAvcrfkgUJQ1aRg="
   },
-  "org/jetbrains/compose/runtime#runtime-saveable-iossimulatorarm64/1.12.0-rc01/metadata": {
+  "org/jetbrains/compose/runtime#runtime-saveable-iossimulatorarm64/1.12.0/metadata": {
    "jar": "sha256-GxtOEc7ORj17jjxMrr6Tk4pDcrZEK+YzZa5LwXuEwRk="
   },
   "org/jetbrains/compose/runtime#runtime-saveable/1.10.0": {
    "module": "sha256-arj+tNQ/o5qZMoaY5NFHk+iu6nCcWmYc4bDfYkkbY+E=",
    "pom": "sha256-2aoJbEhWOhPKXTFsdvVHhgtk95prjz87NbDTOhBsjGo="
   },
-  "org/jetbrains/compose/runtime#runtime-saveable/1.12.0-rc01": {
+  "org/jetbrains/compose/runtime#runtime-saveable/1.12.0": {
    "jar": "sha256-33BvOcsMzqsbWAwywLh9hVIkdY36wtmN3WJD4rpiijY=",
-   "module": "sha256-/5YTfohkgg7UrOET1NnUgIfbhg664pKtaBFFzfzLcnM=",
-   "pom": "sha256-hvPlgHHORtrJzjIbjTp1MWgl/ph3yjE4o4bxhE+LO6M="
+   "module": "sha256-YLdw5lhQJ+AhPaE2fHUn0aWP0p6T1ShAOAz0geDQ4Sk=",
+   "pom": "sha256-Hg9BohKR/5w/mP4WwSBylamcYg5C2tkZoRRdPnBNIXY="
   },
   "org/jetbrains/compose/runtime#runtime/1.10.2": {
    "module": "sha256-YVvm9uNuWeiDhCSGqspbi1NTFq+r8ltTi3nlyy74is8=",
    "pom": "sha256-sF8oFym4GxiwX0jHBRlWKPPEDIV1XsbTkeJNXLbp8us="
   },
+  "org/jetbrains/compose/runtime#runtime/1.12.0": {
+   "jar": "sha256-asCjxy8PIyQwi7sm0r83gftIIGsnVjgWj89UDmuljNQ=",
+   "module": "sha256-i6PyMZ3JMinlnQhcLR02yq+ct9/7IP7v1PqW5tlFDf8=",
+   "pom": "sha256-rwAnxfY0PIzH/82TkmYA0xZnGdpfsF1/Ggvz+HbVNzw="
+  },
   "org/jetbrains/compose/runtime#runtime/1.12.0-beta01": {
    "module": "sha256-z9v1ZLTFXzLe4p+m+1v04zA+xdSwhcNoZ6Uz0l42ZEU=",
    "pom": "sha256-BI/26pMhJhvIUkUVOMImkjkCXZSiZDZSoeUB0qyI624="
   },
-  "org/jetbrains/compose/runtime#runtime/1.12.0-rc01": {
-   "jar": "sha256-asCjxy8PIyQwi7sm0r83gftIIGsnVjgWj89UDmuljNQ=",
-   "module": "sha256-Ef2ONZu3nkUXdrZhGwZO7MMCI/J3j6wks0IoUWoY6js=",
-   "pom": "sha256-/BIwHcC/k/GZn579lzBTYTfpjd3W2s4EYYvNHrAVsKg="
-  },
-  "org/jetbrains/compose/runtime/runtime-iosarm64/1.12.0-rc01/runtime-iosarm64-1.12.0-rc01": {
+  "org/jetbrains/compose/runtime/runtime-iosarm64/1.12.0/runtime-iosarm64-1.12.0": {
    "klib": "sha256-+a0nk79k38vyBCIBLysMrp0Mp7K+aTLu3qaG2YTseM8="
   },
-  "org/jetbrains/compose/runtime/runtime-iossimulatorarm64/1.12.0-rc01/runtime-iossimulatorarm64-1.12.0-rc01": {
+  "org/jetbrains/compose/runtime/runtime-iossimulatorarm64/1.12.0/runtime-iossimulatorarm64-1.12.0": {
    "klib": "sha256-fHs2SA5gvuNMUkZG0uctQht4MEw9pq1MTYD6115Mq0w="
   },
-  "org/jetbrains/compose/runtime/runtime-saveable-iosarm64/1.12.0-rc01/runtime-saveable-iosarm64-1.12.0-rc01": {
+  "org/jetbrains/compose/runtime/runtime-saveable-iosarm64/1.12.0/runtime-saveable-iosarm64-1.12.0": {
    "klib": "sha256-7GnkKMd4uWct1v+FBtwo9bgCK7ASZwqD/vIFQcCpqIs="
   },
-  "org/jetbrains/compose/runtime/runtime-saveable-iossimulatorarm64/1.12.0-rc01/runtime-saveable-iossimulatorarm64-1.12.0-rc01": {
+  "org/jetbrains/compose/runtime/runtime-saveable-iossimulatorarm64/1.12.0/runtime-saveable-iossimulatorarm64-1.12.0": {
    "klib": "sha256-YypMhg4HpgCZvgU13CUlrKbl4Pkh4gaGUndlgbnbwvQ="
   },
-  "org/jetbrains/compose/ui#ui-backhandler-desktop/1.12.0-rc01": {
+  "org/jetbrains/compose/ui#ui-backhandler-desktop/1.12.0": {
    "jar": "sha256-C8AhrMxhbCqZr+DDnKHsKQgvp4p7mYaO0SLRYuq4KL0=",
-   "module": "sha256-zeWWgkDvPCJAqq4E8zrV9Dn/+KpjBqZoEJ8UKFWiEus=",
-   "pom": "sha256-PmGZYsbtmEhoX94Z5chDw4tbg/m4YSM+OALRy3cQZq8="
+   "module": "sha256-vzpW0ppjrkOr6GJ7iaWgbscKGybqc7seB4tnfXjMWFw=",
+   "pom": "sha256-dFWOcRWXhOM820SuuYM57kxRzvhP2KVdUZaFk75+pl8="
   },
-  "org/jetbrains/compose/ui#ui-backhandler-iosarm64/1.12.0-rc01": {
-   "module": "sha256-QmgDm5LUMhCjixYTUzxOdXR6QReGbnUCRgIDPS3OCiY=",
-   "pom": "sha256-kU9Vx/0RFRsP6iOF/SWZmizkpz730dJuKBC0nY/D21Y="
+  "org/jetbrains/compose/ui#ui-backhandler-iosarm64/1.12.0": {
+   "module": "sha256-g3RUgDen6D40NRam+2IHw6x483kAGqRlnLAreDtxFv8=",
+   "pom": "sha256-4kWmFiV/5KBM/ymCSv16+3SgtdlZ1EiUJKwod9u/8lE="
   },
-  "org/jetbrains/compose/ui#ui-backhandler-iosarm64/1.12.0-rc01/metadata": {
+  "org/jetbrains/compose/ui#ui-backhandler-iosarm64/1.12.0/metadata": {
    "jar": "sha256-vUrFahmAkXvbjaDppN+snz738j56w0ibEPNT8bhTs0k="
   },
-  "org/jetbrains/compose/ui#ui-backhandler-iossimulatorarm64/1.12.0-rc01": {
-   "module": "sha256-lL7qijS/czexQ0bKBrx9TUEg6chfpSMH8jZ9LBVSIE8=",
-   "pom": "sha256-cNyHQvxLxMQJP4ktzZEpWvuuGOfvCzjoc0sH73C80qg="
+  "org/jetbrains/compose/ui#ui-backhandler-iossimulatorarm64/1.12.0": {
+   "module": "sha256-x8d+LuEG9QEOsnYKhL4d2gEIx2ZKFRwHOuDs8X3YIA0=",
+   "pom": "sha256-EhMckUOfpEorRxIit+sdvVbkwVqekVT4CxZF2HvUSLY="
   },
-  "org/jetbrains/compose/ui#ui-backhandler-iossimulatorarm64/1.12.0-rc01/metadata": {
+  "org/jetbrains/compose/ui#ui-backhandler-iossimulatorarm64/1.12.0/metadata": {
    "jar": "sha256-vUrFahmAkXvbjaDppN+snz738j56w0ibEPNT8bhTs0k="
   },
+  "org/jetbrains/compose/ui#ui-backhandler/1.12.0": {
+   "jar": "sha256-HLx3/04wMfHX8dmuiuboLIHtCEuF+jjTU/FQVD1+jnc=",
+   "module": "sha256-1DtfgVJ3Wya+xNgHoYc9iWT5ZfyrbKke2xOEGvUiDoY=",
+   "pom": "sha256-KfWF7zbsjP3AdtNONQ9lPfI1oI9FnuscbVVlOBRhcmg="
+  },
   "org/jetbrains/compose/ui#ui-backhandler/1.12.0-beta01": {
    "module": "sha256-rxf4q7HNblwauAh28AzAFRJSsJKY+DmUDHIQySkB0sA=",
    "pom": "sha256-AqHIShqJBflEPUWloyalRv6QwOEVtgkLqeJwdyIhKig="
   },
-  "org/jetbrains/compose/ui#ui-backhandler/1.12.0-rc01": {
-   "jar": "sha256-HLx3/04wMfHX8dmuiuboLIHtCEuF+jjTU/FQVD1+jnc=",
-   "module": "sha256-hk2rxUQAy4Yw+4NFYT69D+lI6lJHhGIwhp5HTVQjpT8=",
-   "pom": "sha256-1plY33qf6h0kFZwexZUuhnhs/y1405RKCy9qc6Tmpus="
+  "org/jetbrains/compose/ui#ui-desktop/1.12.0": {
+   "jar": "sha256-o0Wgci/OgK44f4s8YHd0kt9gUcCVN+UMlW94nyw0HQA=",
+   "module": "sha256-lUMDJhj5RO/lu51Prup+7TJYpGBf2y7RgLuyUzHMztA=",
+   "pom": "sha256-1FR7SK4mJ82XeL2fNE3Y6yWRiWByckp5lYn1x6J6W6M="
   },
   "org/jetbrains/compose/ui#ui-desktop/1.12.0-beta01": {
    "module": "sha256-Zy56ti3kJXNMKiWlv2lfPZv47mP0ymAarbXsaZtuXGM=",
    "pom": "sha256-mEyG5WpR1xWTqvneamY014eXVGMCHQHL6NtifxOMUvw="
   },
-  "org/jetbrains/compose/ui#ui-desktop/1.12.0-rc01": {
-   "jar": "sha256-Z06Uvoh78h0m/0KP44o8mktDn+h4z9vG51/Cbecl7U8=",
-   "module": "sha256-rrJjWVzj08XtAmTfdSqwWxwl29QhmUlFld2YuV4wRWI=",
-   "pom": "sha256-e2Xg87MZUx+D2CQzdTslbfzSUt+u+7G31g1mImi85s8="
+  "org/jetbrains/compose/ui#ui-geometry-desktop/1.12.0": {
+   "jar": "sha256-LN5E2VuiFlTcztOjCYvdFxs+9bF+9/xs7A0lmD28n6A=",
+   "module": "sha256-swm/AauCX1edFAZPYMF8EWnN23kX5t/4sqJt4kydH28=",
+   "pom": "sha256-BcQGn5TsS1XNIwY1YKyuNNRTsW9RIXJZ1bFS8cKm1lk="
   },
   "org/jetbrains/compose/ui#ui-geometry-desktop/1.12.0-beta01": {
    "module": "sha256-KyLCtcbUa8viZZ4KAyfItoJwadXBzEbC7wvIkI1lyLg=",
    "pom": "sha256-nXrRyo2h9zlBb5CPy176aNkCogMVPqlA7BZfMNabCfw="
   },
-  "org/jetbrains/compose/ui#ui-geometry-desktop/1.12.0-rc01": {
-   "jar": "sha256-LN5E2VuiFlTcztOjCYvdFxs+9bF+9/xs7A0lmD28n6A=",
-   "module": "sha256-l8ZinbTsADaIZc1VIscQK5EvpPbbr2CzR1FFNHiiuZI=",
-   "pom": "sha256-FRTNJVwFXjvxwdeNKHVMWmJ+KrxKh+vKpj1Fj+US7M4="
+  "org/jetbrains/compose/ui#ui-geometry-iosarm64/1.12.0": {
+   "module": "sha256-AGYfNU7vfdgE0tLyANakvYHes1zZ9Gp89JU3KqoLAzg=",
+   "pom": "sha256-Ba0oWx/jS4D/b5n9KjHN2M+kAN9Y+FaX3HV6jiUybto="
   },
-  "org/jetbrains/compose/ui#ui-geometry-iosarm64/1.12.0-rc01": {
-   "module": "sha256-jvGQRsCcEOIYTz+QCF+zkE4NlpcTJ693bw6Rj4ITZsQ=",
-   "pom": "sha256-8KWyIzAUov31tfayMkAaeFfuUb6esEF6pCJjVVlZ5fk="
-  },
-  "org/jetbrains/compose/ui#ui-geometry-iosarm64/1.12.0-rc01/metadata": {
+  "org/jetbrains/compose/ui#ui-geometry-iosarm64/1.12.0/metadata": {
    "jar": "sha256-4d7AEOW69O1VRmheXefxFPVpYXSeWcexpwKztH0jFmo="
   },
-  "org/jetbrains/compose/ui#ui-geometry-iossimulatorarm64/1.12.0-rc01": {
-   "module": "sha256-s+4grUi5VUhatDZdJwgO04tv33VhowDqG/YvEsOtm54=",
-   "pom": "sha256-lewV3EZ9/pj22eUI6gsOjdkrMYbl46agMacsXw7l6Z0="
+  "org/jetbrains/compose/ui#ui-geometry-iossimulatorarm64/1.12.0": {
+   "module": "sha256-766OxhpId0LOkGbmQiUjCfLsMWRCDXUpvFN9VVJeQz8=",
+   "pom": "sha256-t3Mhdebs6YPmklF/TEiFOpYuaG9oDe+X22NqyfN/uJM="
   },
-  "org/jetbrains/compose/ui#ui-geometry-iossimulatorarm64/1.12.0-rc01/metadata": {
+  "org/jetbrains/compose/ui#ui-geometry-iossimulatorarm64/1.12.0/metadata": {
    "jar": "sha256-4d7AEOW69O1VRmheXefxFPVpYXSeWcexpwKztH0jFmo="
   },
+  "org/jetbrains/compose/ui#ui-geometry/1.12.0": {
+   "jar": "sha256-ucsT0NuZnVrT+42lptTwgTw5mM6vTeowMcIZZ3juPGA=",
+   "module": "sha256-08YOIP3otK8HWQVGSXzRV2IVK/wdGBFVuef4h4JrEZo=",
+   "pom": "sha256-sGuKaHGSSC7mh1WDB4Uj7XrGoyyEFgwjO8tsXXLXsIg="
+  },
   "org/jetbrains/compose/ui#ui-geometry/1.12.0-beta01": {
    "module": "sha256-aTXNXPQDzd0zdQbAc+CIvlmoAgyXRecCXwiN7YqNmfA=",
    "pom": "sha256-CRxaM9qCv3xmJnA+RKGDBw9hwbn5WhRU3zFPdGJFQNs="
   },
-  "org/jetbrains/compose/ui#ui-geometry/1.12.0-rc01": {
-   "jar": "sha256-ucsT0NuZnVrT+42lptTwgTw5mM6vTeowMcIZZ3juPGA=",
-   "module": "sha256-hENAgn3OaY4zsPqXXz1s2ZwWhF/YFg4U+uzI6xhjU5Y=",
-   "pom": "sha256-F+AMM2AdnzjvFm95gjT9jD4NaENr0mqUhDK0sif64SU="
+  "org/jetbrains/compose/ui#ui-graphics-desktop/1.12.0": {
+   "jar": "sha256-WuBG8HReT0hPOaAgLlVFuP/dGTDFUKYNdvbBypU06v8=",
+   "module": "sha256-v96Ea8eY9OmrET5P55jBDUCSrilYttOm+7Yv1DRmhrE=",
+   "pom": "sha256-PTL4mL+FNFSJbwSu/QuVNoEH7tH5g+OJawYJXmYcetM="
   },
   "org/jetbrains/compose/ui#ui-graphics-desktop/1.12.0-beta01": {
    "module": "sha256-X7WbjlbhiJH0MYHHeeZObtRof0pbIXwJt5LmH9SmKKs=",
    "pom": "sha256-Ulu9afB4WGYIHCTpptUloTAYTXo0j94Z8peO3jjVg+M="
   },
-  "org/jetbrains/compose/ui#ui-graphics-desktop/1.12.0-rc01": {
-   "jar": "sha256-WuBG8HReT0hPOaAgLlVFuP/dGTDFUKYNdvbBypU06v8=",
-   "module": "sha256-7BHDy2+omWDrBAGSw9AO4Yol37P1UAy7GwEE7HJQ4dI=",
-   "pom": "sha256-yOAxKZXZf25ZU24AQZZk+AtI+E+dEZvGBCnh/c1NK6M="
-  },
-  "org/jetbrains/compose/ui#ui-graphics-iosarm64/1.12.0-rc01": {
-   "module": "sha256-Zx3yoHjTwtbYwIVFYxluGfGQz5M+rz89pERRd0N6Qj8=",
-   "pom": "sha256-SCA14YvyN/WN2wSNKkVW8mip6oZlDvzA/K5n2ikFb6M="
+  "org/jetbrains/compose/ui#ui-graphics-iosarm64/1.12.0": {
+   "module": "sha256-mXgu/gjJylFVqUHL2C2Z/PtgtVUyXMJKyN9NxkySHmo=",
+   "pom": "sha256-3viW1U0zjSeZR87sU/hXgUNr2Qa1gIh6J7HCnnWpSPU="
   },
-  "org/jetbrains/compose/ui#ui-graphics-iosarm64/1.12.0-rc01/metadata": {
+  "org/jetbrains/compose/ui#ui-graphics-iosarm64/1.12.0/metadata": {
    "jar": "sha256-IDxPwo9wfrJZbc8ve7b9ZHQL1aBdsD34ZPfH93GZ/Ig="
   },
-  "org/jetbrains/compose/ui#ui-graphics-iossimulatorarm64/1.12.0-rc01": {
-   "module": "sha256-GalNDhpY9Frr8qDthV3lZtcH1wu7L78aJPkdrdNGGGI=",
-   "pom": "sha256-zdBl4r3UWm3QQHxFgb3pmRBrY1wUDvfdXLDzbYfaZpQ="
+  "org/jetbrains/compose/ui#ui-graphics-iossimulatorarm64/1.12.0": {
+   "module": "sha256-qWMiy6OgFY1+MnlcWvfRyGS3jeO0Upwp5/gbn8Mcklo=",
+   "pom": "sha256-4CLMu10Bi9UzNdMIbmE6ZS/ZSx+2Ln/AnE4T/Vqdm2A="
   },
-  "org/jetbrains/compose/ui#ui-graphics-iossimulatorarm64/1.12.0-rc01/metadata": {
+  "org/jetbrains/compose/ui#ui-graphics-iossimulatorarm64/1.12.0/metadata": {
    "jar": "sha256-IDxPwo9wfrJZbc8ve7b9ZHQL1aBdsD34ZPfH93GZ/Ig="
   },
+  "org/jetbrains/compose/ui#ui-graphics/1.12.0": {
+   "jar": "sha256-xmrKI1Z3cOAnnyTpDXBXv70SgnMSExvHxmTcwQB0iNY=",
+   "module": "sha256-c7ylZZNsrGhXDTMC2v25sF1iGQnFkFjm6wctQCfbyR4=",
+   "pom": "sha256-mBjJdgYpLiI4enJsU8vfJZRsClP9aUbrwgDZLQVrF1o="
+  },
   "org/jetbrains/compose/ui#ui-graphics/1.12.0-beta01": {
    "module": "sha256-D79TptfH8DerHxyf1eJqCuQoIQlzo+yCpglnxhqnP2o=",
    "pom": "sha256-FwSF9Frqv3isLsnWS45+7vAmJcwMUNeU0hr8aAl7qZQ="
   },
-  "org/jetbrains/compose/ui#ui-graphics/1.12.0-rc01": {
-   "jar": "sha256-xmrKI1Z3cOAnnyTpDXBXv70SgnMSExvHxmTcwQB0iNY=",
-   "module": "sha256-zht01JyhXx7lj603CrUxHYynEJ+JtOkhCFqtYb9jfUc=",
-   "pom": "sha256-W79z/8yuv1b10qyckMmNfd023yRCZO9C2uAMbHua75U="
+  "org/jetbrains/compose/ui#ui-iosarm64/1.12.0": {
+   "module": "sha256-tQKoC24pQq5OzvoV2TWE2Cp7ocTtCUKOtQg7BtJi5IY=",
+   "pom": "sha256-8bq66EUdifHVFal1eCenQ6+K+O8LATv9mtkgDP//kdg="
   },
-  "org/jetbrains/compose/ui#ui-iosarm64/1.12.0-rc01": {
-   "module": "sha256-tmrYlzRBdfuelNGggNcOhm5+zb5LG28V3qF94aZ4wTI=",
-   "pom": "sha256-NW08eEHU4craR+24jsEf/qTCZiav6I565PuBGN/PIk8="
-  },
-  "org/jetbrains/compose/ui#ui-iosarm64/1.12.0-rc01/metadata": {
+  "org/jetbrains/compose/ui#ui-iosarm64/1.12.0/metadata": {
    "jar": "sha256-ZeiyYX9l4oAFFJltAqkA4t+/WYrMeDNPWjWBoEX+MGU="
   },
-  "org/jetbrains/compose/ui#ui-iossimulatorarm64/1.12.0-rc01": {
-   "module": "sha256-1UtmZZkcWNDIPS0LKSQ+OY1iLvdJ+cMV5fuN4ac1lNg=",
-   "pom": "sha256-97MIiyivzIsNaTbFnxTgfLzAXJhYbqJk/gcwrD/B1Qs="
+  "org/jetbrains/compose/ui#ui-iossimulatorarm64/1.12.0": {
+   "module": "sha256-uWGzk888X5do5lUvWRKxI5UV7Gg+hrpNKtYd3pXj1yk=",
+   "pom": "sha256-fV01N7Eku6kpudMa6DQNnKBfXSQBKSZ7fRY09E6YelM="
   },
-  "org/jetbrains/compose/ui#ui-iossimulatorarm64/1.12.0-rc01/metadata": {
+  "org/jetbrains/compose/ui#ui-iossimulatorarm64/1.12.0/metadata": {
    "jar": "sha256-ZeiyYX9l4oAFFJltAqkA4t+/WYrMeDNPWjWBoEX+MGU="
   },
+  "org/jetbrains/compose/ui#ui-text-desktop/1.12.0": {
+   "jar": "sha256-ZyMx1+FEDyQG9qm209YUdTFs9iLQ276RDke9vWmGHDg=",
+   "module": "sha256-NGbKmpnff5KTpG8Pd6HkQzofmY4uVaC+gsXF5VVJIO4=",
+   "pom": "sha256-1zVXJHV+bUtQuF5HXtxsQRM+5ALv/gLnYuZhT7gW6tI="
+  },
   "org/jetbrains/compose/ui#ui-text-desktop/1.12.0-beta01": {
    "module": "sha256-Z3KdxoPm+WnVRZsXujSp4mIXuJEGGHWNGAEhUv/vH0k=",
    "pom": "sha256-uz6Vwfiy8QVK7ZbYb1DyVFwd2h+fbCCMbc62fIgZR6w="
   },
-  "org/jetbrains/compose/ui#ui-text-desktop/1.12.0-rc01": {
-   "jar": "sha256-ZyMx1+FEDyQG9qm209YUdTFs9iLQ276RDke9vWmGHDg=",
-   "module": "sha256-vnKavfR0I8yI9vWdEpUoeTWM4uBKiI+BInS2xJ7/Fjo=",
-   "pom": "sha256-7x2pKkLkwS/5DhoAFbPkEaGbeT+pjU30R4m3enPvV+E="
-  },
-  "org/jetbrains/compose/ui#ui-text-iosarm64/1.12.0-rc01": {
-   "module": "sha256-fzX+UBWbyrPpdyhMm54ZgWTnhscZk9yQW7RFC7DmXkU=",
-   "pom": "sha256-W3NoHzFFvlK0/Jo/21aHSeWg3118DafAO7Ij0XO4BJc="
+  "org/jetbrains/compose/ui#ui-text-iosarm64/1.12.0": {
+   "module": "sha256-sfeeVU/Z3KWbG2kG0jVciUZUo+HlLQ8n8uBGBxmXJ+8=",
+   "pom": "sha256-d0Ug/5ZjEGEzO1tgWTNiTaQWUi5idpfKnLK7bEQDqF4="
   },
-  "org/jetbrains/compose/ui#ui-text-iosarm64/1.12.0-rc01/metadata": {
+  "org/jetbrains/compose/ui#ui-text-iosarm64/1.12.0/metadata": {
    "jar": "sha256-A/T2l84aAGhkwYUy/5212mPAMIJezjDx4F9+qRAgzys="
   },
-  "org/jetbrains/compose/ui#ui-text-iossimulatorarm64/1.12.0-rc01": {
-   "module": "sha256-tGVuTlDHRQLmyg48JqIgP6KEe7b/20YMB47eGAOJK7w=",
-   "pom": "sha256-fnswyxbLWaOjmo3bXEiFJa0jFIUPK5R7Wy+CfNA4NkY="
+  "org/jetbrains/compose/ui#ui-text-iossimulatorarm64/1.12.0": {
+   "module": "sha256-XSWzXj/6QMxzgQWKaTkzoRtfHgWZiWzF5RiTFZU/dxk=",
+   "pom": "sha256-2/wcWl0vWOEIyMotFQ24APvnIW0EXO7AMWar6iLgFE4="
   },
-  "org/jetbrains/compose/ui#ui-text-iossimulatorarm64/1.12.0-rc01/metadata": {
+  "org/jetbrains/compose/ui#ui-text-iossimulatorarm64/1.12.0/metadata": {
    "jar": "sha256-A/T2l84aAGhkwYUy/5212mPAMIJezjDx4F9+qRAgzys="
   },
+  "org/jetbrains/compose/ui#ui-text/1.12.0": {
+   "jar": "sha256-3eP5W0RVMybYYm4vdt2APUS0ZHKdRSy8onpRuP2Fz4k=",
+   "module": "sha256-iEUbAkBaT3HcxzAHyfRYG5H/J1TALHUJ/w0sduQ0Ihg=",
+   "pom": "sha256-1PkHMpz71CDcesoe2J/eln8UpyuCaQD2SWaiBdhNGTY="
+  },
   "org/jetbrains/compose/ui#ui-text/1.12.0-beta01": {
    "module": "sha256-Q4UDw04lOzclHdBtiPABn0l7OHxIVNqIEdAbSqZM+W0=",
    "pom": "sha256-QFcPHSyBei3VaRzFAh4ai/1Zcd26dcI5/fUhdECtbXk="
   },
-  "org/jetbrains/compose/ui#ui-text/1.12.0-rc01": {
-   "jar": "sha256-3eP5W0RVMybYYm4vdt2APUS0ZHKdRSy8onpRuP2Fz4k=",
-   "module": "sha256-9F0sxQPIEGpdNZpWatOpodTlqgiJ50HrEYncZZhJOQA=",
-   "pom": "sha256-REgOEQCdza79yBaR8la70u7N+AbTyaKZLbIiDObij1k="
-  },
-  "org/jetbrains/compose/ui#ui-tooling-preview-desktop/1.12.0-rc01": {
+  "org/jetbrains/compose/ui#ui-tooling-preview-desktop/1.12.0": {
    "jar": "sha256-GfUAW6on378/Q1/u1E37qck4ujhqxnU9AKZ6JwzXIjE=",
-   "module": "sha256-ZBFAkJyDZLpoaw5vi9LAfbRjo1ndhlkQfMsdCJRQtbw=",
-   "pom": "sha256-ysOaNnMiRNLJUjgkiNRK6Pu30+f/IwYccnWSA/6g1/E="
+   "module": "sha256-m2PJakk5pSgK9KmXrZed8b82lZRuOQyeSa2LVgk4aaM=",
+   "pom": "sha256-EMl3r01SOEas+5zfJB7CqqJRltG90K3VN5dQ9eGKYbo="
   },
-  "org/jetbrains/compose/ui#ui-tooling-preview/1.12.0-rc01": {
+  "org/jetbrains/compose/ui#ui-tooling-preview/1.12.0": {
    "jar": "sha256-2aTqcrJIW80TSYOl/AtcoQ9sj0u3pC+dVWxoMlS/Egk=",
-   "module": "sha256-K4tgQRdEPFLwrqw1kAL7XWENFNeI4Qhw0Z1NFeAxKrs=",
-   "pom": "sha256-fZO5xL5qm0ycwR80hdEzKHzy6h5n/B5Wkn5F98UZsn0="
+   "module": "sha256-W5laAPLZQXwzQZ1dWxHK1TP8vU60wSJe9ehHI3QLRlk=",
+   "pom": "sha256-LjLWQjdPRaBPABsjQBSQ6uvTSlNhsgrdVqpH926VPLY="
   },
-  "org/jetbrains/compose/ui#ui-uikit-iosarm64/1.12.0-rc01": {
-   "module": "sha256-2GSLJh9gH4wR09enZ0xJvn8YTOivlWt+jeOQWwOY/I0=",
-   "pom": "sha256-MMJT+qOPos0Q1+yoHHWWC4un/nRsJDOf+Gcc4tFTiM0="
+  "org/jetbrains/compose/ui#ui-uikit-iosarm64/1.12.0": {
+   "module": "sha256-wpe5wE/i+6qrlWzVJTowfS7N+asuM6RHCB9R/fIr5vs=",
+   "pom": "sha256-QtMtqXE6bHG01FDYF5UDp85bYw66HYOPU7VjVsy8kj8="
   },
-  "org/jetbrains/compose/ui#ui-uikit-iosarm64/1.12.0-rc01/metadata": {
+  "org/jetbrains/compose/ui#ui-uikit-iosarm64/1.12.0/metadata": {
    "jar": "sha256-yF+3y+Xgloc9E6HGASmc8fbPfPZSi1mmU5sg1i/YLGU="
   },
-  "org/jetbrains/compose/ui#ui-uikit-iossimulatorarm64/1.12.0-rc01": {
-   "module": "sha256-YG9kp9+obHvr3iQKyubDJCCKt2+JSe3Fr8yfh4tiD2g=",
-   "pom": "sha256-gIcpYYvQLgmbMUXGBbxgA2xbbXLh+y6VyH+aLy1kFt8="
+  "org/jetbrains/compose/ui#ui-uikit-iossimulatorarm64/1.12.0": {
+   "module": "sha256-PCzBmWbS7X+4BxtZOJ+WRWIY+WQGCxD8MCcqr7H9GWo=",
+   "pom": "sha256-uRvrMOLLWtO5PM11qi+G0cffqVdSWqQA96XPQl6DObk="
   },
-  "org/jetbrains/compose/ui#ui-uikit-iossimulatorarm64/1.12.0-rc01/metadata": {
+  "org/jetbrains/compose/ui#ui-uikit-iossimulatorarm64/1.12.0/metadata": {
    "jar": "sha256-yF+3y+Xgloc9E6HGASmc8fbPfPZSi1mmU5sg1i/YLGU="
   },
-  "org/jetbrains/compose/ui#ui-uikit/1.12.0-rc01": {
+  "org/jetbrains/compose/ui#ui-uikit/1.12.0": {
    "jar": "sha256-axl+MetJAS/Qvc0HxVjrXVpXYkZoXpVBvD0rcTNa7ug=",
-   "module": "sha256-MdjGiMvGb5Z3uhnHl9QwjbPTzR2l5NOVdHxVuUqkRJE=",
-   "pom": "sha256-B3B/3Me9PUefxSvjtlC3MSoc8wA5yvTIEVUcu0FcReA="
+   "module": "sha256-aeQIzHZJcv/hk3xlVzcmU8/5vJXxAdqGKTniqvljfIE=",
+   "pom": "sha256-LkVaUzv8+s4MAKBQPEWAFg/39SIYX6SPeye7Gi3m3HQ="
+  },
+  "org/jetbrains/compose/ui#ui-unit-desktop/1.12.0": {
+   "jar": "sha256-fEmY8SJPJB2+iPpZcB1pfVmP6JeaSsrtcXuDZdTNkwA=",
+   "module": "sha256-9qujSD1o4uSFdFe784YByX6W3/JDSTB9u2dQSntXtkc=",
+   "pom": "sha256-wQ9jPN7fULG/ef/ohvgWuADaKWy9ipyrnLw/jkMeuuU="
   },
   "org/jetbrains/compose/ui#ui-unit-desktop/1.12.0-beta01": {
    "module": "sha256-Zj6TGKv2xIlu/B5PA6A/bLF2xnd4d3wzrF+qBc+vAYw=",
    "pom": "sha256-OiwSj77Y7m8INI7PQE2lE5D1zAE/nh3v6li+sMx/6NI="
   },
-  "org/jetbrains/compose/ui#ui-unit-desktop/1.12.0-rc01": {
-   "jar": "sha256-fEmY8SJPJB2+iPpZcB1pfVmP6JeaSsrtcXuDZdTNkwA=",
-   "module": "sha256-Vcg566JIzgQfSUARcWp75o2wycYsCm8QDayvfusJ5Ks=",
-   "pom": "sha256-jvhZNS9AF+x6vsujCx7AnkzW8ngmT7NSgQZbw/OzUGY="
-  },
-  "org/jetbrains/compose/ui#ui-unit-iosarm64/1.12.0-rc01": {
-   "module": "sha256-e39FybE8dOXksZ2lrZpiace9HyGDHzJeBim3YSxfpuQ=",
-   "pom": "sha256-k0HRfAKqSEesrWL3PfI6H5gKqh17FBqlcxbqvUaayyE="
+  "org/jetbrains/compose/ui#ui-unit-iosarm64/1.12.0": {
+   "module": "sha256-y8HHEuKdMYsGzGgJBdrkttaBSxfi34oKD0K5ezhIcRk=",
+   "pom": "sha256-i8Sc23XR72bhkKdvW7Wo8ktwi3Nj0kSxqKO+2MCCSFI="
   },
-  "org/jetbrains/compose/ui#ui-unit-iosarm64/1.12.0-rc01/metadata": {
+  "org/jetbrains/compose/ui#ui-unit-iosarm64/1.12.0/metadata": {
    "jar": "sha256-a+TgIOEse0OQkcJ6wyeuPOBgIgE1zO0Q1G0CKFUbf8w="
   },
-  "org/jetbrains/compose/ui#ui-unit-iossimulatorarm64/1.12.0-rc01": {
-   "module": "sha256-Ovk8DAaKYNiVYfhIVjmUfdYf+0iHWmkg9eQlL7HwMto=",
-   "pom": "sha256-xi+Hz0WzWXq9aB4zmDjHAfBnJIajojUshAZ+oLkJkB0="
+  "org/jetbrains/compose/ui#ui-unit-iossimulatorarm64/1.12.0": {
+   "module": "sha256-y2zNEqj6JCkoBWLMnb2K7dK/wwEyFgDilY7/PYW1eu0=",
+   "pom": "sha256-/tlbihOnh7UtLvKQZ/UCMpbEuAMnF5HGuyyKV0vHPEY="
   },
-  "org/jetbrains/compose/ui#ui-unit-iossimulatorarm64/1.12.0-rc01/metadata": {
+  "org/jetbrains/compose/ui#ui-unit-iossimulatorarm64/1.12.0/metadata": {
    "jar": "sha256-a+TgIOEse0OQkcJ6wyeuPOBgIgE1zO0Q1G0CKFUbf8w="
   },
   "org/jetbrains/compose/ui#ui-unit/1.10.0": {
    "module": "sha256-PODKlwhqnA3bqCKx7Q7M/n5AcNZCrQANU67aPbQWoPQ=",
    "pom": "sha256-0P7QBw5chUstacDAV99eaV7sXOkfq0upfBEJqwEjuYA="
   },
+  "org/jetbrains/compose/ui#ui-unit/1.12.0": {
+   "jar": "sha256-KjsSDfox2/o9Pd8yfP9KHBXwUP8MGeZPacHiQdtqByo=",
+   "module": "sha256-oK82aL/9pLwNYDcll2/2PoRNXjcLCu5dblnpE7xgTSM=",
+   "pom": "sha256-Ya7sl8VU/33WCiHNsAAbBPKLHXeyrtW1We4ufGJpXxw="
+  },
   "org/jetbrains/compose/ui#ui-unit/1.12.0-beta01": {
    "module": "sha256-wMCx9bjzo8pK8AibCxQLKDoDsdMkdiJXKw6Ef6/IRmE=",
    "pom": "sha256-itG8VmgcM+0dKRRRP2Ewt3WB73BziPGUHEbBap8hEt0="
   },
-  "org/jetbrains/compose/ui#ui-unit/1.12.0-rc01": {
-   "jar": "sha256-KjsSDfox2/o9Pd8yfP9KHBXwUP8MGeZPacHiQdtqByo=",
-   "module": "sha256-5Eg8VRdjggAqtqmAG7sLSO0dftNbucOZBXaJQ+bNzvc=",
-   "pom": "sha256-63YrMmx9N1HI8dBQYHABfcSihPtG9s4lDRR9Y7uUw8k="
-  },
-  "org/jetbrains/compose/ui#ui-util-desktop/1.12.0-rc01": {
+  "org/jetbrains/compose/ui#ui-util-desktop/1.12.0": {
    "jar": "sha256-u4HpdIybyt6uuZurZH4hRC5i4lOjpJeiE8aOBAyys4U=",
-   "module": "sha256-ejnT8BpwlKWRZhrdZqRSmmP/B9ga+bj8rzUCyf2uSfI=",
-   "pom": "sha256-NB52u4ZSC7kX3vSkZQJZMdLMGCukgwh6r7hKED6MQqI="
+   "module": "sha256-fJezf6ZGc+Z926WEV7pt94UcHIJ6uIxOtZv9QOjqdjg=",
+   "pom": "sha256-+o3KnB6XWnz6rkseXAeeYLdCblK60h07SW1nreJA2GY="
   },
-  "org/jetbrains/compose/ui#ui-util-iosarm64/1.12.0-rc01": {
-   "module": "sha256-FXZSJJwCr/0d+iCcDSFOQ+VWOaV56tY2YqYwf8ZTDdw=",
-   "pom": "sha256-G/EYO4kIgl3tdtcylhZVIcyJESk53kRuqR95rIXnOb0="
+  "org/jetbrains/compose/ui#ui-util-iosarm64/1.12.0": {
+   "module": "sha256-AARplCNnSlHBPc/sE28pi1G2rjE4IfKtOnoW3ViqgUs=",
+   "pom": "sha256-vZ5je5+mXS/mBhI4lfiixPZlcE2niwiD27FQZy6kOMY="
   },
-  "org/jetbrains/compose/ui#ui-util-iosarm64/1.12.0-rc01/metadata": {
+  "org/jetbrains/compose/ui#ui-util-iosarm64/1.12.0/metadata": {
    "jar": "sha256-XxJeX4ja4znxAP97gkanyn+IpK3PB7RSBUcZL6xnltI="
   },
-  "org/jetbrains/compose/ui#ui-util-iossimulatorarm64/1.12.0-rc01": {
-   "module": "sha256-fQM/12a+CGXwHQHTQxDCo8hSP/Mw2zNOJ5QrQL/7Ulo=",
-   "pom": "sha256-/4hcmfq0yGllfq7E1EILNCuqCgnX9+VDWDyZuYAAgaQ="
+  "org/jetbrains/compose/ui#ui-util-iossimulatorarm64/1.12.0": {
+   "module": "sha256-Fsi63pGU4FP7xgJymPJ6JRe7i+TsXCdKMJQxn/XZ5W8=",
+   "pom": "sha256-DjVSjklxNOx501dzle1B1mr12CQ8mwL0wgLybNh3ar8="
   },
-  "org/jetbrains/compose/ui#ui-util-iossimulatorarm64/1.12.0-rc01/metadata": {
+  "org/jetbrains/compose/ui#ui-util-iossimulatorarm64/1.12.0/metadata": {
    "jar": "sha256-XxJeX4ja4znxAP97gkanyn+IpK3PB7RSBUcZL6xnltI="
   },
+  "org/jetbrains/compose/ui#ui-util/1.12.0": {
+   "jar": "sha256-NlCCj991HvX5VnN2a3cLrIeKsojeCDWASHxHIK9mkD0=",
+   "module": "sha256-yCpm8gXLksPjvUTp5TLwxU6G7J61xOUle5FklXIYJLo=",
+   "pom": "sha256-/4VTcqjWfQvb8Rsjqq6t66zdgNjfCgceea2Z5iyCluM="
+  },
   "org/jetbrains/compose/ui#ui-util/1.12.0-beta01": {
    "module": "sha256-rhZw/wJQBWGnKswB42vKd7OhBcJLNCgY9m2vbXqv7O0=",
    "pom": "sha256-qwvHRsIUcr0Zq6utorC9+HaP7W2BQFaMyYloPhiMLY4="
   },
-  "org/jetbrains/compose/ui#ui-util/1.12.0-rc01": {
-   "jar": "sha256-NlCCj991HvX5VnN2a3cLrIeKsojeCDWASHxHIK9mkD0=",
-   "module": "sha256-63Z0IDQD6QML01wKoPUCt2RIyhOrkwhGcyRaiJUOTYM=",
-   "pom": "sha256-nbhjUZbwnaPCvwJnZAqGLgoV3VwYWHDb24LoCJL9/K4="
+  "org/jetbrains/compose/ui#ui/1.12.0": {
+   "jar": "sha256-5XDWOGt6xOqxs4Bb0LdPgk5Ar3WwDn62RFMFnFcHhgo=",
+   "module": "sha256-4SY8Ztrr2rlHntzFqgsT4bv1t7EeREyIE1z3eImHmd0=",
+   "pom": "sha256-04muUHpKblpkqqJ0HU7uoU7BV6YoBoFz5EvS3NZLgQY="
   },
   "org/jetbrains/compose/ui#ui/1.12.0-beta01": {
    "module": "sha256-1U5ydKZzOy3GIRllYHOaOLCaDKsxA240VDTMf37DrII=",
    "pom": "sha256-5tThIvP6CJX4mevRiYhWi+cNYQB1dL3SVg7Q03u1nx0="
   },
-  "org/jetbrains/compose/ui#ui/1.12.0-rc01": {
-   "jar": "sha256-5XDWOGt6xOqxs4Bb0LdPgk5Ar3WwDn62RFMFnFcHhgo=",
-   "module": "sha256-jeEzlmNDsR0jDFIQaCpCSF0WgTXqykjxwai6IMPrCcc=",
-   "pom": "sha256-k4CU/cxm+ogDMHbXUFPo4ZLT5t7rFYL2XY8VkJL0lCE="
-  },
-  "org/jetbrains/compose/ui/ui-backhandler-iosarm64/1.12.0-rc01/ui-backhandler-iosarm64-1.12.0-rc01": {
+  "org/jetbrains/compose/ui/ui-backhandler-iosarm64/1.12.0/ui-backhandler-iosarm64-1.12.0": {
    "klib": "sha256-dsKrq7Wnta/SWZsRHnx8VPQmrH4bKf2johtNeoPb+mU="
   },
-  "org/jetbrains/compose/ui/ui-backhandler-iossimulatorarm64/1.12.0-rc01/ui-backhandler-iossimulatorarm64-1.12.0-rc01": {
+  "org/jetbrains/compose/ui/ui-backhandler-iossimulatorarm64/1.12.0/ui-backhandler-iossimulatorarm64-1.12.0": {
    "klib": "sha256-+32pz3DiriOdH433y+DHtXHaiWbc7PbN5l930fxbQCc="
   },
-  "org/jetbrains/compose/ui/ui-geometry-iosarm64/1.12.0-rc01/ui-geometry-iosarm64-1.12.0-rc01": {
+  "org/jetbrains/compose/ui/ui-geometry-iosarm64/1.12.0/ui-geometry-iosarm64-1.12.0": {
    "klib": "sha256-zvBpBneQH+T/Cty8izY/5eOzoUbZcIOVYkfA6FUyI18="
   },
-  "org/jetbrains/compose/ui/ui-geometry-iossimulatorarm64/1.12.0-rc01/ui-geometry-iossimulatorarm64-1.12.0-rc01": {
+  "org/jetbrains/compose/ui/ui-geometry-iossimulatorarm64/1.12.0/ui-geometry-iossimulatorarm64-1.12.0": {
    "klib": "sha256-sJuf4fmliwQ7j1h1KlFlSyR14uZO8cRd/JRKmDPY9eM="
   },
-  "org/jetbrains/compose/ui/ui-graphics-iosarm64/1.12.0-rc01/ui-graphics-iosarm64-1.12.0-rc01": {
+  "org/jetbrains/compose/ui/ui-graphics-iosarm64/1.12.0/ui-graphics-iosarm64-1.12.0": {
    "klib": "sha256-iiiUIO8L/1VIQO5muhkcUx9JQQI5VG9jBFZgxefueJw="
   },
-  "org/jetbrains/compose/ui/ui-graphics-iossimulatorarm64/1.12.0-rc01/ui-graphics-iossimulatorarm64-1.12.0-rc01": {
+  "org/jetbrains/compose/ui/ui-graphics-iossimulatorarm64/1.12.0/ui-graphics-iossimulatorarm64-1.12.0": {
    "klib": "sha256-Y1h7badntX7CDouKTNueobZF6QiG04SXwsypujjj7+o="
   },
-  "org/jetbrains/compose/ui/ui-iosarm64/1.12.0-rc01/ui-iosarm64-1.12.0-rc01": {
+  "org/jetbrains/compose/ui/ui-iosarm64/1.12.0/ui-iosarm64-1.12.0": {
    "klib": "sha256-hC0bYSvgb7C+pz2KY+HpnABTBoBrbEXBT9hcSvgCp94="
   },
-  "org/jetbrains/compose/ui/ui-iossimulatorarm64/1.12.0-rc01/ui-iossimulatorarm64-1.12.0-rc01": {
+  "org/jetbrains/compose/ui/ui-iossimulatorarm64/1.12.0/ui-iossimulatorarm64-1.12.0": {
    "klib": "sha256-7ocd5PaaUdxhrtlT2QZnGY/aDn9u4qS2vuP88gLpCPY="
   },
-  "org/jetbrains/compose/ui/ui-text-iosarm64/1.12.0-rc01/ui-text-iosarm64-1.12.0-rc01": {
+  "org/jetbrains/compose/ui/ui-text-iosarm64/1.12.0/ui-text-iosarm64-1.12.0": {
    "klib": "sha256-AyCym4ZPUxkN0BpnLSF2x8mQGJ8bK5+8O2YGN7r/AmQ="
   },
-  "org/jetbrains/compose/ui/ui-text-iossimulatorarm64/1.12.0-rc01/ui-text-iossimulatorarm64-1.12.0-rc01": {
+  "org/jetbrains/compose/ui/ui-text-iossimulatorarm64/1.12.0/ui-text-iossimulatorarm64-1.12.0": {
    "klib": "sha256-6RfKjOEpVyHPSRb545Cvlti8WWFG2C1TL625AXZAkuA="
   },
-  "org/jetbrains/compose/ui/ui-uikit-iosarm64/1.12.0-rc01/ui-uikit-iosarm64-1.12.0-rc01": {
+  "org/jetbrains/compose/ui/ui-uikit-iosarm64/1.12.0/ui-uikit-iosarm64-1.12.0": {
    "klib": "sha256-g2Y5Xg52TK4yCJJR1FcYcB78PN1tf7nL+oUlFMVJZbo="
   },
-  "org/jetbrains/compose/ui/ui-uikit-iosarm64/1.12.0-rc01/ui-uikit-iosarm64-1.12.0-rc01-cinterop-utils": {
+  "org/jetbrains/compose/ui/ui-uikit-iosarm64/1.12.0/ui-uikit-iosarm64-1.12.0-cinterop-utils": {
    "klib": "sha256-fRTOQqPdM3UXWbILAzFgmdXYA5CLPYsKLTrRvns+4vI="
   },
-  "org/jetbrains/compose/ui/ui-uikit-iossimulatorarm64/1.12.0-rc01/ui-uikit-iossimulatorarm64-1.12.0-rc01": {
+  "org/jetbrains/compose/ui/ui-uikit-iossimulatorarm64/1.12.0/ui-uikit-iossimulatorarm64-1.12.0": {
    "klib": "sha256-NksT4duSkjVZ4WfLRh4u4O0FeraFAiRI+LXyxgywtZg="
   },
-  "org/jetbrains/compose/ui/ui-uikit-iossimulatorarm64/1.12.0-rc01/ui-uikit-iossimulatorarm64-1.12.0-rc01-cinterop-utils": {
+  "org/jetbrains/compose/ui/ui-uikit-iossimulatorarm64/1.12.0/ui-uikit-iossimulatorarm64-1.12.0-cinterop-utils": {
    "klib": "sha256-OsBcTXcW2vYtmkQCS5I99CBpxqPCNhZPBu/duOqSdQM="
   },
-  "org/jetbrains/compose/ui/ui-unit-iosarm64/1.12.0-rc01/ui-unit-iosarm64-1.12.0-rc01": {
+  "org/jetbrains/compose/ui/ui-unit-iosarm64/1.12.0/ui-unit-iosarm64-1.12.0": {
    "klib": "sha256-6UtH1PoeWc374kGd1Sn6SYoi3iQMbyAaK5aJwtZI3OA="
   },
-  "org/jetbrains/compose/ui/ui-unit-iossimulatorarm64/1.12.0-rc01/ui-unit-iossimulatorarm64-1.12.0-rc01": {
+  "org/jetbrains/compose/ui/ui-unit-iossimulatorarm64/1.12.0/ui-unit-iossimulatorarm64-1.12.0": {
    "klib": "sha256-T9ODSwRsKifVDptvOwWRPjk6KIbQOINsZYxIXgRmyDI="
   },
-  "org/jetbrains/compose/ui/ui-util-iosarm64/1.12.0-rc01/ui-util-iosarm64-1.12.0-rc01": {
+  "org/jetbrains/compose/ui/ui-util-iosarm64/1.12.0/ui-util-iosarm64-1.12.0": {
    "klib": "sha256-S3tIAcGZJPyFpNP+roY7jkGaAeDtSRsPNqTcAHqHgBA="
   },
-  "org/jetbrains/compose/ui/ui-util-iossimulatorarm64/1.12.0-rc01/ui-util-iossimulatorarm64-1.12.0-rc01": {
+  "org/jetbrains/compose/ui/ui-util-iossimulatorarm64/1.12.0/ui-util-iossimulatorarm64-1.12.0": {
    "klib": "sha256-OGx0Dc2Fcx0g6kIEzydBNpH+b+uN2WbP6P9X/gs1ojE="
   },
   "org/jetbrains/kotlin#compose-compiler-gradle-plugin/2.4.10": {
diff --git a/pkgs/by-name/ru/rush-lyrics/package.nix b/pkgs/by-name/ru/rush-lyrics/package.nix
index 6486c9758d7f..4e299eb77afb 100644
--- a/pkgs/by-name/ru/rush-lyrics/package.nix
+++ b/pkgs/by-name/ru/rush-lyrics/package.nix
@@ -34,13 +34,13 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   pname = "rush-lyrics";
-  version = "6.6.1";
+  version = "6.7.1";
 
   src = fetchFromGitHub {
     owner = "shub39";
     repo = "Rush";
     tag = finalAttrs.version;
-    hash = "sha256-bUsr2JKAXZPNfRoAnbo433ojfioQ6v6IzNCzUaYMqAA=";
+    hash = "sha256-EeONyTVKunOU28im/vtsDLmcSAQr0PclCZXRfqn/A3Y=";
   };
 
   patches = [
