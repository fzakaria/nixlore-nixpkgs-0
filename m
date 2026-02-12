From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stirling-pdf: 1.5.0 -> 2.5.3
Date: Thu, 12 Feb 2026 17:27:18 +0000
Message-ID: <489858.patch.456b441a60e3@nixpkgs.nixlore.dev>
In-Reply-To: <489858@nixpkgs.nixlore.dev>
References: <489858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489858/commits/456b441a60e34874b533659cfda5a0e744ad5467
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stirling-pdf/deps.json   | 2393 ++++++++++++----------
 pkgs/by-name/st/stirling-pdf/package.nix |    4 +-
 2 files changed, 1284 insertions(+), 1113 deletions(-)

diff --git a/pkgs/by-name/st/stirling-pdf/deps.json b/pkgs/by-name/st/stirling-pdf/deps.json
index 49ad04b86595..8b79cbc32afe 100644
--- a/pkgs/by-name/st/stirling-pdf/deps.json
+++ b/pkgs/by-name/st/stirling-pdf/deps.json
@@ -88,66 +88,66 @@
    "module": "sha256-IFNqlfL+sr9DBRKMaq7Lb9idxFeYqchfJgK4qAnXUNs=",
    "pom": "sha256-Q1z/VXiZht7arXF/aPuo1UgklHhWLc2EsirU1lZvRAs="
   },
-  "com/diffplug/spotless#com.diffplug.spotless.gradle.plugin/8.0.0": {
-   "pom": "sha256-P/Oh7RadAeWWadmHM4wl8jDaB9YpUlOPDdT5R3YokDY="
+  "com/diffplug/spotless#com.diffplug.spotless.gradle.plugin/8.1.0": {
+   "pom": "sha256-WLC07UmzsZBytVxxEcCZGgf5ttIHCa+KpHDHFBFK+/s="
   },
-  "com/diffplug/spotless#spotless-lib-extra/4.0.0": {
-   "jar": "sha256-eU/w7Rnmc9WDQiAay+mWa7V8opNptlkapAfpH3EIc2c=",
-   "module": "sha256-dqvsZm0K6Bu7X0LZSYmo9NBgzIv4HAWXyzycbJ8weA0=",
-   "pom": "sha256-mFOj57ehlVHOyeTfguC9ODVt9gOmFcOjOZCEYD8ZPTQ="
+  "com/diffplug/spotless#spotless-lib-extra/4.1.0": {
+   "jar": "sha256-89LYSdUlL9w2kqm55VXg7SxLb2ISBEu/iFonhHpS+h0=",
+   "module": "sha256-Z7AlfzG54dXdmkFpIp+Zl6mccsH5QM+o5TwHK7jrzP0=",
+   "pom": "sha256-CKFyPQwSnRRNZKeUG3eck1qzHVqOC9diYKlfiWF6Kz8="
   },
-  "com/diffplug/spotless#spotless-lib/4.0.0": {
-   "jar": "sha256-N40MNuxkPDeA+rUo52uvANqE/ZRKp1epM/Z3rCg9M84=",
-   "module": "sha256-92+01yygh52jJV5JO6u5d9b/zZjBRnpQ68oDHCqhBls=",
-   "pom": "sha256-+cBI1/AcYo5IvXJAaj3WVp2p1ic1wgv1Tf8/XwxdqAI="
+  "com/diffplug/spotless#spotless-lib/4.1.0": {
+   "jar": "sha256-2dXlznJKQHHDttlkM3RPO2mifGbg8tftNyt6HfYSwKE=",
+   "module": "sha256-TLc9TXvNjHtrvzCPcp1Mt5zM3MbX03zJN5rJiHB+GtM=",
+   "pom": "sha256-84OKz/iMtyW1zZAQrp6Dr2ulEd/7ryTJ2UegxaGfcos="
   },
-  "com/diffplug/spotless#spotless-plugin-gradle/8.0.0": {
-   "jar": "sha256-SBsYKnFP49cVsGv7aNYcwSv5legJIsSSu+BJVp7ImSg=",
-   "module": "sha256-r/+o5mZMvgJa0XGjawqR2EoPmR66Ppyw8QBMOn5cDJk=",
-   "pom": "sha256-1bqWuk97BrrT2ObX/uAcy+vrA7tvvzoq509UApXddYU="
+  "com/diffplug/spotless#spotless-plugin-gradle/8.1.0": {
+   "jar": "sha256-50Jhlu33nAm6ijVLoVdIogqUo63nzFH/hy4rqDxZWME=",
+   "module": "sha256-iSv7fB4a8yrjtFj9qVOJ9WQYay1MzWIJcEb8aQzUmmg=",
+   "pom": "sha256-NTKvUMPFnvvGcJGqfAyDROj4u3wEqg8Yrd2rzQWR7qA="
   },
   "com/fasterxml#oss-parent/69": {
    "pom": "sha256-OFbVhKqhyOM86UxnJE9x9vcFOKJZ/+jngXYbn6qth18="
   },
-  "com/fasterxml/jackson#jackson-base/2.19.2": {
-   "pom": "sha256-/779Z5U5lKd12QJsscFvkrqB0cHBMX7oorma4AnSYUM="
+  "com/fasterxml/jackson#jackson-base/2.19.4": {
+   "pom": "sha256-oiH4cFNq9OnLxLLDiUDpDE9XgczOa3UMisMMygsxd2o="
   },
-  "com/fasterxml/jackson#jackson-bom/2.19.2": {
-   "pom": "sha256-IgBr5w/QGAmemcbCesCYIyDzoPPCzgU8VXA1eaXuowM="
+  "com/fasterxml/jackson#jackson-bom/2.19.4": {
+   "pom": "sha256-srOsxSG2d/MShDMHZjEmmvkPKM+no4SeP/mekZDzzyk="
   },
   "com/fasterxml/jackson#jackson-parent/2.19.3": {
    "pom": "sha256-I9GGyNjNBgFdAixxDHFUI9Zg1J4pc7FYcLApzCYBhoI="
   },
-  "com/fasterxml/jackson/core#jackson-annotations/2.19.2": {
-   "jar": "sha256-5RZ0OjFtz4PFcv/Jy26MXowTSIDIxRVbAvezTpxdw88=",
-   "module": "sha256-MZtf0wd2wFk8yNxajX4ITkuQcJpDUGQYQqu9WfyByBU=",
-   "pom": "sha256-SVAWGuCtZsaze8Ku0S0hxleeF3ltv86Yixm40MIjpck="
+  "com/fasterxml/jackson/core#jackson-annotations/2.19.4": {
+   "jar": "sha256-qyY4P6PBDA3x/9G7A12BFhwFmxr3GSfXPCRHPAWLqhY=",
+   "module": "sha256-O8Y10CJDzhXPR0SPPNEuH0jRNc91nuNimRe0itUwGM0=",
+   "pom": "sha256-6kG6JNzVdd6ygL+IlYPS2wh12xYW9kAr8MzpuxlyeWA="
   },
-  "com/fasterxml/jackson/core#jackson-core/2.19.2": {
-   "jar": "sha256-qnfq8pKTqGjEc3IZT3xSh9d9k3CwTqJdP//B5JBLWIA=",
-   "module": "sha256-Ua8uZ3g6XXJETeajB8jj7ZMAklbNJ+ghkVVZohZcCUI=",
-   "pom": "sha256-gfatIwlG88U9gYwZ/l7hEcH6MxuRXEvajQGC5rT/1lA="
+  "com/fasterxml/jackson/core#jackson-core/2.19.4": {
+   "jar": "sha256-Rmrk3E9wVPUVJfQhHfQR2aZNZcwWmZXTK/SeIOb1huU=",
+   "module": "sha256-xl2MefyKC8RQM1vPvzOVj4e3vyoI5gPBoOirhyexLfY=",
+   "pom": "sha256-hjwE2k0N052I7HQRzernB0H4GrmMTciGxc7lsaswzdc="
   },
-  "com/fasterxml/jackson/core#jackson-databind/2.19.2": {
-   "jar": "sha256-ChvU6bDWcOYy1A7oxiWtN2IzUC8DwvWIm66pXQJbR6c=",
-   "module": "sha256-xgFVg0SRj0CDS7bVg4EepsiDvwaigXmkx04voYswbGg=",
-   "pom": "sha256-2KebdQK2m/JQaEwZCpiCOJImaG1dlikGdW2BzVskO4I="
+  "com/fasterxml/jackson/core#jackson-databind/2.19.4": {
+   "jar": "sha256-t4HEMb6HDesL+EQh6Z53TCVqcB9LpnjfgCSPVc0W/3Q=",
+   "module": "sha256-/YuUFZlve545fZpUhIokaDu2qdqq3w7OE89hLXGuqbw=",
+   "pom": "sha256-Nrlj3dJhedQIIIFR4lrpEOIy/8Bc/SizB9FGM6fvXss="
   },
-  "com/fasterxml/jackson/module#jackson-module-parameter-names/2.19.2": {
-   "jar": "sha256-XK/vmHWbQKQYYx6RJXkwpeMKvBYtmmkMHjZdu9rN/ss=",
-   "module": "sha256-OqrxKhsJMj016N4m7fuiqZb3UtLmR8aqNeQj8Ir8RaI=",
-   "pom": "sha256-aHbM5vRN6SArRmfQuSJhkKlmCct4Z2jLUhyQ+TjStEE="
+  "com/fasterxml/jackson/module#jackson-module-parameter-names/2.19.4": {
+   "jar": "sha256-kaHy8bWVxNXJAqfW04M1Sjupv4exm98dRz9VMG95xuU=",
+   "module": "sha256-sbFfNIEqSspoFLcb1UA7TynYqmo13VzKWy5tyVGUVHQ=",
+   "pom": "sha256-z0mvoWn/eNKS5nwQnLdLP8lGB6Nd7dmxSyQBtIQsnao="
   },
-  "com/fasterxml/jackson/module#jackson-modules-java8/2.19.2": {
-   "pom": "sha256-o8wywUW5Yr45UE+FNsrGISTry1rVAy2TC8ck/flOgqQ="
+  "com/fasterxml/jackson/module#jackson-modules-java8/2.19.4": {
+   "pom": "sha256-kGeaTt1w4qAbLlArdC0YgSOos6B/SDSfnP7stS0kXE0="
   },
-  "com/github/jk1#gradle-license-report/2.9": {
-   "jar": "sha256-6/1tqFFlTFMhbuqe2hSFwS4M1t5amRm/XalzWgIfMq8=",
-   "module": "sha256-QTmlCEgcNprg8mJ/qDh/HiDlhgDyA3zcHNqhZOBW8jU=",
-   "pom": "sha256-gbVLKUR0kUFfgeK6oNmL9YY+Hiz4ri3bunYHrsJQ2Qg="
+  "com/github/jk1#gradle-license-report/3.0.1": {
+   "jar": "sha256-EV7wwu5CsShScbtbJA3hH5gKf6ECG1rhyfnPvkh1aqo=",
+   "module": "sha256-eCU2OnEOtLJ6EXhHHmvDHLaQPAmSmVAdaqV2FAkEGM0=",
+   "pom": "sha256-pgJglYTpLkGbQbB/8g13lwne95nGPBdduKFlLZtSKTY="
   },
-  "com/github/jk1/dependency-license-report#com.github.jk1.dependency-license-report.gradle.plugin/2.9": {
-   "pom": "sha256-p5yk3+Bp1zf68HXI9LbGRxwuXOqOFUaUauMz10f93wI="
+  "com/github/jk1/dependency-license-report#com.github.jk1.dependency-license-report.gradle.plugin/3.0.1": {
+   "pom": "sha256-KtyjUQ4ziZELZTZTPXXBpROgyE/hKV/KWLVlBrTh9OY="
   },
   "com/github/psxpaul#gradle-execfork-plugin/0.2.0": {
    "jar": "sha256-609z3xPuJPsZUuCpBUxWGO8H8NYjhr+tGgSZDfDLOmU=",
@@ -158,25 +158,25 @@
    "jar": "sha256-dmrSoHg/JoeWLIrXTO7MOKKLn3Ki0IXuQ4t4E+ko0Mc=",
    "pom": "sha256-GYidvfGyVLJgGl7mRbgUepdGRIgil2hMeYr+XWPXjf4="
   },
-  "com/google/code/gson#gson-parent/2.11.0": {
-   "pom": "sha256-issfO3Km8CaRasBzW62aqwKT1Sftt7NlMn3vE6k2e3o="
+  "com/google/code/gson#gson-parent/2.13.2": {
+   "pom": "sha256-g6tSip1Q/XauuK1vcns+6ct2ZYYlV3TtFsqMTHbZ2s0="
   },
   "com/google/code/gson#gson-parent/2.8.9": {
    "pom": "sha256-sW4CbmNCfBlyrQ/GhwPsN5sVduQRuknDL6mjGrC7z/s="
   },
-  "com/google/code/gson#gson/2.11.0": {
-   "jar": "sha256-V5KNblpu3rKr03cKj5W6RNzkXzsjt6ncKzCcWBVSp4s=",
-   "pom": "sha256-wOVHvqmYiI5uJcWIapDnYicryItSdTQ90sBd7Wyi42A="
+  "com/google/code/gson#gson/2.13.2": {
+   "jar": "sha256-3QzhtVo+0ggMtw+cZVhQzahsIGhiMQAJ3LXlyVJlpeA=",
+   "pom": "sha256-OqBqp8D5rwkpYaQtCVeOQyS+FGNIoO5u1HhX98Jne3Y="
   },
   "com/google/code/gson#gson/2.8.9": {
    "pom": "sha256-r97W5qaQ+/OtSuZa2jl/CpCl9jCzA9G3QbnJeSb91N4="
   },
-  "com/google/errorprone#error_prone_annotations/2.27.0": {
-   "jar": "sha256-JMkjNyxY410LnxagKJKbua7cd1IYZ8J08r0HNd9bofU=",
-   "pom": "sha256-TKWjXWEjXhZUmsNG0eNFUc3w/ifoSqV+A8vrJV6k5do="
+  "com/google/errorprone#error_prone_annotations/2.41.0": {
+   "jar": "sha256-pW54K1tQgRrCBAc6NVoh2RWiEH/OE+xxEzGtA29mD8w=",
+   "pom": "sha256-oVHfHi4LSGGNiwahgHSKKbOrs5sbI5b2och5pydIjG4="
   },
-  "com/google/errorprone#error_prone_parent/2.27.0": {
-   "pom": "sha256-+oGCnQSVWd9pJ/nJpv1rvQn4tQ5tRzaucsgwC2w9dlQ="
+  "com/google/errorprone#error_prone_parent/2.41.0": {
+   "pom": "sha256-xTg4jXYKXByY3PBvbtPP5fEaZRgn21y9LtgojHlcrUI="
   },
   "com/googlecode/concurrent-trees#concurrent-trees/2.6.1": {
    "jar": "sha256-BONySYTipcv1VgbPo3KlvT08XSohUzpwBOPN5Tl2H6U=",
@@ -186,16 +186,6 @@
    "jar": "sha256-1lImlJcTxMYaeE9BxRFn57Axb5N2Q5jrup5DNrPZVMI=",
    "pom": "sha256-5O1sZpYgNm+ZOSBln+CsfLyD11PbwNwOseUplzr5byM="
   },
-  "com/squareup/okhttp3#logging-interceptor/4.12.0": {
-   "jar": "sha256-8+jV8JA8JQwrVdL0f8/gCOgGNDhdqDhRYcemOq7Qx0w=",
-   "module": "sha256-LiFIzSE7T49U1m0FSKIoBX4fe2czLg+Xmxoc42sidqc=",
-   "pom": "sha256-MVkkh9X6euW87fZ4Bqy93Eh9zPROH9t/z3zlNkrPyFw="
-  },
-  "com/squareup/okhttp3#okhttp-urlconnection/4.12.0": {
-   "jar": "sha256-dMDj+MPfCx0yq52DlEjJFFhtPoR5YR5Dhv7PprPwoms=",
-   "module": "sha256-qQHvrIuBpvn+bJcHCONTvUvR2gO5Kd+sAadhey1P6jE=",
-   "pom": "sha256-qZz5k4JeWi/xL1CXM5jnyfxXAFU2i98QJqee/PtebXI="
-  },
   "com/squareup/okhttp3#okhttp/4.12.0": {
    "jar": "sha256-sQUAgbFLt6On5VpNPvAbXc+rxFO0VzpPwBl2cZHV9OA=",
    "module": "sha256-YH4iD/ghW5Kdgpu/VPMyiU8UWbTXlZea6vy8wc6lTPM=",
@@ -210,50 +200,38 @@
    "module": "sha256-akesUDZOZZhFlAH7hvm2z832N7mzowRbHMM8v0xAghg=",
    "pom": "sha256-rrO3CiTBA+0MVFQfNfXFEdJ85gyuN2pZbX1lNpf4zJU="
   },
-  "com/thoughtworks/xstream#xstream-parent/1.4.21": {
-   "pom": "sha256-ABV+MPwdz+XmVD6Iy4dj223KVm5SWJzthSu/eY2s3eY="
-  },
-  "com/thoughtworks/xstream#xstream/1.4.21": {
-   "jar": "sha256-9WWG895ZripJQwrLyfJ5QrjFzr7JJFyGn65xNnMzM+w=",
-   "pom": "sha256-2TFXvSlStMSp4Q2RXijyl8KiGSEQVLQ77N64IHJidns="
-  },
   "commons-codec#commons-codec/1.17.1": {
    "pom": "sha256-f6DbTYFQ2vkylYuK6onuJKu00Y4jFqXeU1J4/BMVEqA="
   },
-  "commons-codec#commons-codec/1.18.0": {
-   "jar": "sha256-ugBfMEzvkqPe3iSjitWsm4r8zw2PdYOdbBM4Y0z39uQ=",
-   "pom": "sha256-dLkW2ksDhMYZ5t1MGN7+iqQ4f3lSBSU8+0u7L0WM3c4="
+  "commons-codec#commons-codec/1.19.0": {
+   "jar": "sha256-XDiB5PVWhV6cUykn7gyd/elMxmdg1YBcAxpZiHBwr18=",
+   "pom": "sha256-4PMmn6I94MgxMMVln1+VFMxUIsC830Xy6uAEp4ufyjQ="
   },
   "commons-io#commons-io/2.16.1": {
-   "jar": "sha256-9B97qs1xaJZEes6XWGIfYsHGsKkdiazuSI2ib8R3yE8=",
    "pom": "sha256-V3fSkiUceJXASkxXAVaD7Ds1OhJIbJs+cXjpsLPDj/8="
   },
+  "commons-io#commons-io/2.20.0": {
+   "jar": "sha256-35C7oP48tYa38WTnj+j49No/LdXCf6ZF+IgQDMwl3XI=",
+   "pom": "sha256-vb34EHLBkO6aixgaXFj1vZF6dQ+xOiVt679T9dvTOio="
+  },
   "dev/equo/ide#solstice/1.8.1": {
    "jar": "sha256-bluizOgTvh1xzNwuzz5JJxsU5pG/u7GhFM86MOdzsQ0=",
    "module": "sha256-pnYDnqavCPJXtG4Hwr8VcaRqTUtbnMuGw/yY0H+v6hs=",
    "pom": "sha256-arSo7K4qu9NrkZ0Lm5+yTBdxSPE+U2TJegxu4Ro/xCY="
   },
-  "edu/sc/seis/launch4j#edu.sc.seis.launch4j.gradle.plugin/4.0.0": {
-   "pom": "sha256-TtWqaTreNMWne6IY1Jf4Lrf0ADl1surG71/v/W1pgYE="
+  "io/github/hakky54#ayza-bom/10.0.2": {
+   "pom": "sha256-gXw+F0EB49hDuuZaExMNrY4bkzluE1W1rWdpQQRdjdI="
   },
-  "edu/sc/seis/launch4j#launch4j/4.0.0": {
-   "jar": "sha256-NP36amMCquvKuhIcQXhyTImZynP1GcId4xuTHVWy3tc=",
-   "module": "sha256-TCKDiOnYqBc4dp15SaMyPj6kjstNGqQ1FYBUdeiykHY=",
-   "pom": "sha256-wNuHvSCkUBtAtvHAQhQ72tGD01E4tQjNjKH0DMGf3Y8="
+  "io/github/hakky54#ayza-parent/10.0.2": {
+   "pom": "sha256-8CGZPgOkhKi9HQbcbH8qYAepKsEQK9XdrJvhMFnfHN8="
   },
-  "io/github/hakky54#sslcontext-kickstart-bom/8.3.6": {
-   "pom": "sha256-vRw5cU+BlPtQbphtvneTcWRGaHhs4pdUPcLkj64hJA4="
+  "io/github/hakky54#ayza/10.0.2": {
+   "jar": "sha256-mqBjBJk6/1Z326dpxnfleDZPV5PLrxVpsrXzm3ERmns=",
+   "pom": "sha256-RBE2IyFz1etTP+/8ltqgNT+PDLaVAzypYx7Mjmjd0zU="
   },
-  "io/github/hakky54#sslcontext-kickstart-parent/8.3.6": {
-   "pom": "sha256-Wh4MIe5Y9AuzGppFkK6TnDMz/oH0wDD8wYXXFh4JLYo="
-  },
-  "io/github/hakky54#sslcontext-kickstart/8.3.6": {
-   "jar": "sha256-5fpoinAmZ2+XCTODj2A1IzR9hAR9Iee3v+z0IrMvJ/A=",
-   "pom": "sha256-AMzuBEbKPCrxdkzXP2jiIkGy39TyeHLjii8IBfiafb4="
-  },
-  "io/github/x-stream#mxparser/1.2.2": {
-   "jar": "sha256-ru7iOjMD2BG8qHkOp/JbU0MUhhwDz/Ntr9zCGAlp65c=",
-   "pom": "sha256-I1AiQk4S8zGB9iraGcxEKAGbaXZXw8OSzjVxYKQi+qg="
+  "io/github/hakky54#sude/2.0.2": {
+   "jar": "sha256-+I49Ax270v6huYSB3wZGoluNY9knltbzD5B9UYdZWzk=",
+   "pom": "sha256-w4owIG6ouVgRgFNI7Lecs9NRffg1uhDGYNOV7HYYFEE="
   },
   "io/spring/dependency-management#io.spring.dependency-management.gradle.plugin/1.1.7": {
    "pom": "sha256-GbsWq11jWb/4jOlcgLAefjRFFX+qHXSuXPA6RnzqHgQ="
@@ -279,12 +257,6 @@
    "jar": "sha256-s6lAjnxR4I7w47/MCPRD9uwPYZG6jNfBjVPSsi5b28A=",
    "pom": "sha256-UBoP8F2EpK0Q9t4lvpT0k5i3CjG+jzoO2fTGtE++/uQ="
   },
-  "net/sf/launch4j#launch4j/3.50": {
-   "pom": "sha256-1716EuPm1bR/Ou0p/4g89cTKnie3GWkQZnkzH6N+xy0="
-  },
-  "net/sf/launch4j#launch4j/3.50/core": {
-   "jar": "sha256-2U8eT20fHhl9Es7vpwot75OMzxbig+mjx0Cmb/WGvW8="
-  },
   "org/antlr#antlr4-master/4.7.2": {
    "pom": "sha256-upnLJdI5DzhoDHUChCoO4JWdHmQD4BPM/2mP1YVu6tE="
   },
@@ -307,19 +279,25 @@
   "org/apache#apache/33": {
    "pom": "sha256-14vYUkxfg4ChkKZSVoZimpXf5RLfIRETg6bYwJI6RBU="
   },
+  "org/apache#apache/35": {
+   "pom": "sha256-6il9zRFBNui46LYwIw1Sp2wvxp9sXbJdZysYVwAHKLg="
+  },
   "org/apache/commons#commons-compress/1.27.1": {
-   "jar": "sha256-KT2A9UtTa3QJXc1+o88KKbv8NAJRkoEzJJX0Qg03DRY=",
    "pom": "sha256-34zBqDh9TOhCNjtyCf3G0135djg5/T/KtVig+D+dhBw="
   },
+  "org/apache/commons#commons-compress/1.28.0": {
+   "jar": "sha256-4VIpRSGEVvNkmjm8Sv1wzkvUZiIVGdun03jyFBpGQso=",
+   "pom": "sha256-Az9MeNYy2ojQ646tl0/BSiZDks6/EqtsaNbOp63wxko="
+  },
   "org/apache/commons#commons-lang3/3.13.0": {
    "pom": "sha256-/3zqTrI53WIRdRDavlGo1fDJ5MxCa8PowsIhpxj4ZIQ="
   },
   "org/apache/commons#commons-lang3/3.16.0": {
    "pom": "sha256-4oA4OVbC5ywd6zowezt18F7kNkm31D8CFfe2x7Fe6iw="
   },
-  "org/apache/commons#commons-lang3/3.17.0": {
-   "jar": "sha256-bucx31yOWil2ocoCO2uzIOqNNTn75kyKHVy3ZRJ8M7Q=",
-   "pom": "sha256-NRxuSUDpObHzMN9H9g8Tujg9uB7gCBga9UHzoqbSpWw="
+  "org/apache/commons#commons-lang3/3.20.0": {
+   "jar": "sha256-aeXJ+jXaelGl/SCZ3+VqLY0yzyM+L213DnlhRkQCY/Q=",
+   "pom": "sha256-fKg7JwnB56ngO1ds1BQiGQN5SJqAhm5UL4yLlVQRoqo="
   },
   "org/apache/commons#commons-parent/58": {
    "pom": "sha256-LUsS4YiZBjq9fHUni1+pejcp2Ah4zuy2pA2UbpwNVZA="
@@ -333,11 +311,11 @@
   "org/apache/commons#commons-parent/72": {
    "pom": "sha256-Q0Xev8dnsa6saKvdcvxn0YtSHUs5A3KhG2P/DFhrIyA="
   },
-  "org/apache/commons#commons-parent/73": {
-   "pom": "sha256-TtRFYLB/hEhHnf0eg6Qiuk6D5gs25RsocaxQKm1cG+o="
+  "org/apache/commons#commons-parent/85": {
+   "pom": "sha256-0Yn/LAAn6Wu2XTHm8iftKvlmFps2rx6XPdW6CJJtx7U="
   },
-  "org/apache/commons#commons-parent/79": {
-   "pom": "sha256-Yo3zAUis08SRz8trc8euS1mJ5VJqsTovQo3qXUrRDXo="
+  "org/apache/commons#commons-parent/92": {
+   "pom": "sha256-lPbAJ7FfZAKZXdGyx+o1v+HryItoMrMTQ2i0GZhyGVM="
   },
   "org/apache/httpcomponents#httpcomponents-parent/13": {
    "pom": "sha256-5Ch4ZwNYVsc3QgNo3VhuXlfnAgmBNYQM89c+nINj17M="
@@ -345,23 +323,23 @@
   "org/apache/httpcomponents#httpcomponents-parent/14": {
    "pom": "sha256-Xc62qyBqQZF5Jz8V0NK0cvlHK7t0fGyLfpbar3jMRSc="
   },
-  "org/apache/httpcomponents/client5#httpclient5-parent/5.5": {
-   "pom": "sha256-IlLZjPJibTGepzwPNpZXURTxc5UEuwajvJUrt1opyaQ="
+  "org/apache/httpcomponents/client5#httpclient5-parent/5.5.1": {
+   "pom": "sha256-4O4QIcIIMoq/dcPd0fLx0xR24Pm/zIifoep5v/tzFtU="
   },
-  "org/apache/httpcomponents/client5#httpclient5/5.5": {
-   "jar": "sha256-SWtLDo1fOoE5pdJjhIbTBHWLrDqcOddpifZjz9k1T8k=",
-   "pom": "sha256-X7Zn7Afcjf7Y9rsUahresLev3459826ILart2wrcd38="
+  "org/apache/httpcomponents/client5#httpclient5/5.5.1": {
+   "jar": "sha256-Lh5dDM9g0Hi6xuOwKQdq+oQzpqbZPu/bRrzlByC1i30=",
+   "pom": "sha256-84HRveWBuzaZLxRnSprIj3Nis+NcSKmYBbxW4d+TFkc="
   },
-  "org/apache/httpcomponents/core5#httpcore5-h2/5.3.4": {
-   "jar": "sha256-H7TzTkthLnwSetaTM1WDWHhQsXzpscNm+d4cpJ/ix4E=",
-   "pom": "sha256-zsGQjdjoavkI22E/I6CTt1lgvEpcaI5X9u9BmYtsUos="
+  "org/apache/httpcomponents/core5#httpcore5-h2/5.3.6": {
+   "jar": "sha256-R5qKpeb5kDCipEamjR9iMgaYkydG+BH8ZWoeoGuUGE0=",
+   "pom": "sha256-lYEsK/vPPsHWciilQHF5qJhSoUr9jTIYQFnqnSVCTVs="
   },
-  "org/apache/httpcomponents/core5#httpcore5-parent/5.3.4": {
-   "pom": "sha256-Iyuj6AizQJPByLh2XNvqSQ4FrLfK9KQTbh9HDIykrOw="
+  "org/apache/httpcomponents/core5#httpcore5-parent/5.3.6": {
+   "pom": "sha256-3kVXRSKzj9A1kJXNQdeKQ4IXoQr5DCD9LCpHgMR6cws="
   },
-  "org/apache/httpcomponents/core5#httpcore5/5.3.4": {
-   "jar": "sha256-8rL9egFk6MMSDNhDe8n+pDkjnhZcFyYrPpB9qn6Xn4A=",
-   "pom": "sha256-NMsQqf+CzT+yBfasdsfpHrazHyL4wnSJUtvbm2ZXpbc="
+  "org/apache/httpcomponents/core5#httpcore5/5.3.6": {
+   "jar": "sha256-j7RSjT6XCspEBSOhvWmKOJ+nEOz+pMXGCWaYuG0Wac4=",
+   "pom": "sha256-jjcEPG/EAon+Pwyv0z0NfhoQrOT3RJW7xb45WGYUcY8="
   },
   "org/awaitility#awaitility-kotlin/4.0.3": {
    "jar": "sha256-66iiOFFxL0WzGvZ/gwbHYC/0TaAh0UZwl/41LeVlo9s=",
@@ -374,16 +352,16 @@
    "jar": "sha256-G8JCQg80krW4xo8Ujk5BAfbqglUnznk74iwMb/o7USE=",
    "pom": "sha256-P8iCHmLEEy5xfNk1wB0dOTTov7sPklphhPj2oo2jasY="
   },
-  "org/bouncycastle#bcprov-jdk18on/1.78.1": {
-   "jar": "sha256-rdWRXmrPxqtYNuH9il4hxkiFNqjB8h84bus78oC3Atc=",
-   "pom": "sha256-KJEtE5+e7RQcOUNx++W6b//5HnjxycuDSPlEok0gTtI="
+  "org/bouncycastle#bcprov-jdk18on/1.83": {
+   "jar": "sha256-gs86Kvdmw7yHT202ufIKi5mo8Jdi3HduiiJ6Rdjaqvs=",
+   "pom": "sha256-yHzwb1qsRlY4Dx1EGyRZ++Bm7IErKUab0LP8uLsgV0o="
   },
-  "org/eclipse/jgit#org.eclipse.jgit-parent/7.3.0.202506031305-r": {
-   "pom": "sha256-EuCm1BYOBfIGFJVPhMPmemiCdBhQJTysHHTj+5nXmjQ="
+  "org/eclipse/jgit#org.eclipse.jgit-parent/7.4.0.202509020913-r": {
+   "pom": "sha256-1TcU7SZJuBcyiPZUBeVPvvdRZWuRSAxUWfTcAZIAJHI="
   },
-  "org/eclipse/jgit#org.eclipse.jgit/7.3.0.202506031305-r": {
-   "jar": "sha256-xMTho+sa/p3Gqck7HIkG6qq5panNtcld5MyA7/TKDcE=",
-   "pom": "sha256-vWj77cwn8P6jA6dOS4JFmyRaL8IR0DZDrda/XpxYVyg="
+  "org/eclipse/jgit#org.eclipse.jgit/7.4.0.202509020913-r": {
+   "jar": "sha256-m8fPLQQAoTDjQF5K6ceHddm9sQNwmNALLY6nlDbzp/M=",
+   "pom": "sha256-XwwOLNvW14gwL6hLKNDFOKBjNLoIEvxkJSBQkHIi0ws="
   },
   "org/eclipse/platform#org.eclipse.osgi/3.23.200": {
    "jar": "sha256-jZQFjq0/RlGQAWaSSmd8O+tumW8HL6vzhf/dcFELxJM=",
@@ -453,75 +431,66 @@
    "module": "sha256-3iOxFLPkEZqP5usXvtWjhSgWaYus5nBxV51tkn67CAo=",
    "pom": "sha256-Fp3ZBKSw9lIM/+ZYzGIpK/6fPBSpifqSEgckzeQ6mWg="
   },
-  "org/junit#junit-bom/5.11.0": {
-   "module": "sha256-9+2+Z/IgQnCMQQq8VHQI5cR29An1ViNqEXkiEnSi7S0=",
-   "pom": "sha256-5nRZ1IgkJKxjdPQNscj0ouiJRrNAugcsgL6TKivkZE0="
-  },
   "org/junit#junit-bom/5.11.0-M2": {
    "module": "sha256-hkd6vPSQ1soFmqmXPLEI0ipQb0nRpVabsyzGy/Q8LM4=",
    "pom": "sha256-Sj/8Sk7c/sLLXWGZInBqlAcWF5hXGTn4VN/ac+ThfMg="
   },
-  "org/junit#junit-bom/5.11.3": {
-   "module": "sha256-S/D1PO6nx5D9+9JNujyeBM3FGGQnnuv8V6qkc+vKA4A=",
-   "pom": "sha256-8T3y5Mrx/rzlZ2Z+fDeBAaAzHVPRMk1uLf467Psfd3Q="
-  },
   "org/junit#junit-bom/5.11.4": {
    "module": "sha256-qaTye+lOmbnVcBYtJGqA9obSd9XTGutUgQR89R2vRuQ=",
    "pom": "sha256-GdS3R7IEgFMltjNFUylvmGViJ3pKwcteWTpeTE9eQRU="
   },
-  "org/junit#junit-bom/5.12.2": {
-   "module": "sha256-3nCsXZGlJlbYiQptI7ngTZm5mxoEAlMN7K1xvzGyc14=",
-   "pom": "sha256-zvgP7IZFT2gGv7DfJGabXG8y4styhTnqhZ9H39ybvBc="
+  "org/junit#junit-bom/5.13.0": {
+   "module": "sha256-v3UwQWgCi0oJde+GVIArFVrq5H5pT2iUJfTFqfHj6IU=",
+   "pom": "sha256-1I9UvAWY2rDpGg2XXH18lUZm6sT+5jlBh24/kuoeWcY="
+  },
+  "org/junit#junit-bom/5.13.1": {
+   "module": "sha256-M8B6uXJHkKblhZugfWkResUwQ5ckVFqBxBeeMnLHXeg=",
+   "pom": "sha256-+mhFHqgwVy7UP/5R11tqBfel5mWmAqUfSda+AgY6ZfM="
+  },
+  "org/junit#junit-bom/5.13.4": {
+   "module": "sha256-6Vkoj94bGwUNm8CC/HhniRKNpdKFMJFGj8pQQQS99AA=",
+   "pom": "sha256-16CKmbJQLwu2jNTh+YTwv2kySqogi9D3M2bAP8NUikI="
+  },
+  "org/junit#junit-bom/5.14.1": {
+   "module": "sha256-J4rLEczJmYaUIkOG+W+0lBoi7bQstEbJLg8fMwFLa0g=",
+   "pom": "sha256-AbAd+jZlULQKxXYFSKfXKLYQnRfEUeg4ZNHl4M6GLJQ="
   },
   "org/junit#junit-bom/5.9.3": {
    "module": "sha256-tAH9JZAeWCpSSqU0PEs54ovFbiSWHBBpvytLv87ka5M=",
    "pom": "sha256-TQMpzZ5y8kIOXKFXJMv+b/puX9KIg2FRYnEZD9w0Ltc="
   },
-  "org/panteleyev#jpackage-gradle-plugin/1.7.5": {
-   "jar": "sha256-evjp9GGY3Z9ZlIWYg2kPTur5NUdDNcHYZII9ISc7zBw=",
-   "module": "sha256-NDELD0lwgFpjrdOhnEFGhdAJOoHTO+oQ3uqs/uoGGOo=",
-   "pom": "sha256-JH+7IsCYxixUJ9N4vNH9h1fQ7Y5yfFxNbZuNqwSIhrI="
-  },
-  "org/panteleyev/jpackageplugin#org.panteleyev.jpackageplugin.gradle.plugin/1.7.5": {
-   "pom": "sha256-Gc7VJbA647rikt6xAdbLkhGicEeKI6w+G9/LXeG8rdM="
-  },
   "org/slf4j#slf4j-api/1.7.36": {
+   "jar": "sha256-0+9XXj5JeWeNwBvx3M5RAhSTtNEft/G+itmCh3wWocA=",
    "pom": "sha256-+wRqnCKUN5KLsRwtJ8i113PriiXmDL0lPZhSEN7cJoQ="
   },
-  "org/slf4j#slf4j-api/2.0.13": {
-   "jar": "sha256-58KkjoUVuh9J+mN9V7Ti9ZCz9b2XQHrGmcOqXvsSBKk=",
-   "pom": "sha256-UYBc/agMoqyCBBuQbZhl056YI+NYoO62I3nf7UdcFXE="
-  },
-  "org/slf4j#slf4j-bom/2.0.13": {
-   "pom": "sha256-evJy16c44rmHY3kf/diWBA6L6ymKiP1gYhRAeXbNMQo="
-  },
   "org/slf4j#slf4j-parent/1.7.36": {
    "pom": "sha256-uziNN/vN083mTDzt4hg4aTIY3EUfBAQMXfNgp47X6BI="
   },
-  "org/slf4j#slf4j-parent/2.0.13": {
-   "pom": "sha256-Z/rP1R8Gk1zqhWFaBHddcNgL/QOtDzdnA1H5IO0LtYo="
+  "org/sonarqube#org.sonarqube.gradle.plugin/7.2.2.6593": {
+   "pom": "sha256-0aZoW5g6MbZWs9Ztbn+zdjx7fpVotMZGBtzOkkUjRvo="
   },
-  "org/sonarqube#org.sonarqube.gradle.plugin/6.3.1.5724": {
-   "pom": "sha256-Fxgf38G49fZ2BFG9Hyyt3Gdwf0HzOGn0bdHCNGmsjQg="
+  "org/sonarsource/parent#parent/86.0.0.3040": {
+   "pom": "sha256-bDSnDP5S0eF/PCLHVeLkXtegI6hR7rOqxtjMMDdC5Dw="
   },
-  "org/sonarsource/parent#parent/83.0.0.2369": {
-   "pom": "sha256-01GmWHGSs8N+88VSW4MZ/vE4M7YwCZCBwCfiHWMzfv0="
+  "org/sonarsource/scanner/gradle#sonarqube-gradle-plugin/7.2.2.6593": {
+   "jar": "sha256-bk27tTw2E0R8XOR+Hdfm34pdBuTlzpaQYIO2Z5EzY8I=",
+   "module": "sha256-JXmpX+lAVj8sIFXZTy5i0z2DFP4E8nof9eZaUZpjSp0=",
+   "pom": "sha256-gT0yfWWWrbo/kR5Bcn4+2DEMEwflwbNhy2UWrlaHsPo="
   },
-  "org/sonarsource/scanner/gradle#sonarqube-gradle-plugin/6.3.1.5724": {
-   "jar": "sha256-uxCZqUgDxueuZ1b1JJMemfx1hvDd1Bb8+mtZ3fCE2D4=",
-   "module": "sha256-DPumZdFZd0aHNlTKtGAea2UUrgl5pQCLkBj2Yg+fnOg=",
-   "pom": "sha256-zFFAPmpC0SHLgjcLKOpAJNEwEgud1o4ETa2kog9N0+M="
+  "org/sonarsource/scanner/lib#sonar-scanner-download-cache/4.0.1.1587": {
+   "jar": "sha256-1kzCzuRsSP/6yJ7mipvjyTSEsAsBxyHRHLcJqlmgHAE=",
+   "pom": "sha256-tPBgWSBaEiTcmobJ8EtJiCe/GgnpPpBgQLBlef5ej9A="
   },
-  "org/sonarsource/scanner/lib#sonar-scanner-java-library-batch-interface/3.3.1.450": {
-   "jar": "sha256-rb/vIFOVek6WOdtpcwuoOgkKX4+hzDQkoSLCxmYyl9k=",
-   "pom": "sha256-s9e6R9/C3hzJ5M8GLfxQF6Oy40ZtNgmOYc6fVBR7hfQ="
+  "org/sonarsource/scanner/lib#sonar-scanner-java-library-batch-interface/4.0.1.1587": {
+   "jar": "sha256-CWQm4hmM2tZQFDkLpOx7nIAufSdHEI2mkFvIV2N906Q=",
+   "pom": "sha256-K7tzXZLBTjLT2datGcXC4IoAbadVATneR4Vl8r0Uj/A="
   },
-  "org/sonarsource/scanner/lib#sonar-scanner-java-library-parent/3.3.1.450": {
-   "pom": "sha256-fXPto/IKWRpHm2VuTG1WI6N0BWcqw+LL9QsaD+s3TEk="
+  "org/sonarsource/scanner/lib#sonar-scanner-java-library-parent/4.0.1.1587": {
+   "pom": "sha256-mqOAyc92RNNKhthaiPT5OwPF3CxdO2+usTq9PPV+Ppc="
   },
-  "org/sonarsource/scanner/lib#sonar-scanner-java-library/3.3.1.450": {
-   "jar": "sha256-zSlBpxpwWpbBgeEJA/Lk94cIfrfknZm22tpAjcXdkXY=",
-   "pom": "sha256-Aj134k5b/jwVDgAleeVoTBAdXB3HqGAXPtL+3L1hUic="
+  "org/sonarsource/scanner/lib#sonar-scanner-java-library/4.0.1.1587": {
+   "jar": "sha256-IYuIJECo0N0RaHqtvPT5sKMn0SERgyAAo5Wi9Jbo6Qo=",
+   "pom": "sha256-ANRx0SG4eBGZyI0ZN+N2RGxwn3l5ZnyK5X090beMa50="
   },
   "org/sonatype/oss#oss-parent/5": {
    "pom": "sha256-FnjUEgpYXYpjATGu7ExSTZKDmFg7fqthbufVqH9SDT0="
@@ -540,33 +509,33 @@
   "org/springdoc/openapi-gradle-plugin#org.springdoc.openapi-gradle-plugin.gradle.plugin/1.9.0": {
    "pom": "sha256-tl5WbBE1MB1a3ZBIt2+eSkYygpKKJ27CMFDL64QIWd0="
   },
-  "org/springframework#spring-core/6.2.11": {
-   "jar": "sha256-od5v8tiMBUQkaDYLifiBt3/3o5O4zVsdV1h1ay4kf4o=",
-   "module": "sha256-GeuETmap4UhDGB+BSyNfaQsgGoEuGyxleiHAfkpP6+M=",
-   "pom": "sha256-/WrFgJ6d9jy0KXDViNyiKUPzRFfbusSi/pDh9axiVJQ="
+  "org/springframework#spring-core/6.2.15": {
+   "jar": "sha256-7+vtYJkq7wC/uIhx6OpZBChCWqQtTNvty4jKPkfPBbA=",
+   "module": "sha256-u6GcNNaHEXLme+gXreYVmNHYVJQS5nHVM35WPPEMJUQ=",
+   "pom": "sha256-sY2BOckW6c7cMVOKFTd+HYBJtNd7EUxFLObPT/IK/nc="
   },
-  "org/springframework#spring-jcl/6.2.11": {
-   "jar": "sha256-pdkpI7ZYY3xixIHcROqwKa/BuBaxDY0P2l7WNxXzz4U=",
-   "module": "sha256-HkXgaDrLoCn50ftWGqWlTqdAzHqAMMt6WDeOs6C92RQ=",
-   "pom": "sha256-zgEwE3kvwGe6DSZsqA1M01YzSIMgNHWWEzniYk432LA="
+  "org/springframework#spring-jcl/6.2.15": {
+   "jar": "sha256-HDLWje7EwGlX4zEdMv8FkK4DhEtJ5cLh2hVCSEEWW8s=",
+   "module": "sha256-uk+M4Nnn3Dnb3Tg+z3wmI2CPhvpIh9aEC053BuXJbz0=",
+   "pom": "sha256-9DqwJv4y60AHbkYHaZtj2X61vxiQNSYh+4TslcoT9y0="
   },
-  "org/springframework/boot#org.springframework.boot.gradle.plugin/3.5.6": {
-   "pom": "sha256-vMD9hA5J80z2ci7gU9ydLTkJ0AhGr1U7LJ3h59wdMNI="
+  "org/springframework/boot#org.springframework.boot.gradle.plugin/3.5.9": {
+   "pom": "sha256-soBY18HCF9zBhky/HQphRqGKKmXhnVl5plY6nl5yhj0="
   },
-  "org/springframework/boot#spring-boot-buildpack-platform/3.5.6": {
-   "jar": "sha256-kK0VQw0dsgB3Csy97yDERvZbbxCljRnE9MEY0Q7iyLI=",
-   "module": "sha256-n4TD8AfZqk/Jv5til/AcvlIZQxoBpa/8i9hzQ4BBW8M=",
-   "pom": "sha256-hVLg2Wcfe5D6bqsr30Zt2xrYyu06b6Ki2LREqpkRmRg="
+  "org/springframework/boot#spring-boot-buildpack-platform/3.5.9": {
+   "jar": "sha256-qH+FXralgw3LyUpB9/E3WTH1KTpW5z4tcX2lJIA4ta4=",
+   "module": "sha256-qjloEVIYB2gIFZo6/0hj7EpPE/X1yCfA2bt3lLdEZMU=",
+   "pom": "sha256-Qr42AAthXmSeyjV4hk3lsW58mOCN3ccuaUm3y6ISWLA="
   },
-  "org/springframework/boot#spring-boot-gradle-plugin/3.5.6": {
-   "jar": "sha256-dNOtlSVxtaiR3/nXr/ayMkosA2SPymejmCCcpK249y4=",
-   "module": "sha256-O3wuZKJr6Usn8v3Tk7PB25LbnHgV4zudF4cgo1TD4Fw=",
-   "pom": "sha256-memWbdVNsTWsu29GTlCIwHZCFhZQdqz2mSddkVQ9qF4="
+  "org/springframework/boot#spring-boot-gradle-plugin/3.5.9": {
+   "jar": "sha256-16UgE44dPrP0RHEKxMiGlEYcni9bssmT8vuqw+tpCWU=",
+   "module": "sha256-gAxkM01wgv5WUrzVgV4eoC1a2YADf8Yuas4Lxj2YaXw=",
+   "pom": "sha256-hgVj2lNhkvksergNc9RRVT5j5j8UQOj6KD9kpZ9v9MI="
   },
-  "org/springframework/boot#spring-boot-loader-tools/3.5.6": {
-   "jar": "sha256-TYJP++QjZ2TN6l/nqpFKipt9K1eHJ8xRbmokY7gUE30=",
-   "module": "sha256-Q5i8H7Y45UYhd1bAIoPiLe3CigrILPS4wbgynD6MVzE=",
-   "pom": "sha256-FRQIxEDvH0/7aj29kqrEOMCPN/4k4HhZh8nOn5gAaG0="
+  "org/springframework/boot#spring-boot-loader-tools/3.5.9": {
+   "jar": "sha256-QSvYBEDl9+FyS/gwVL0cCCanQc6r0PEsGW74DM9bFhk=",
+   "module": "sha256-MVrTuxbO3a3+UHJrMBI2mGijBQ1Y6CxomprDOaGxM1U=",
+   "pom": "sha256-PrgxyGRLOz7p0uXLfq+AJj6g8fopHNhWEWQH0gPKOMI="
   },
   "org/tomlj#tomlj/1.0.0": {
    "jar": "sha256-Mml8dWeykhxHNnioILE/xkcAqoe7FFdu60jQ7VhHz9Q=",
@@ -575,34 +544,30 @@
   "org/tukaani#xz/1.9": {
    "jar": "sha256-IRswbPxE+Plt86Cj3a91uoxSie7XfWDXL4ibuFX1NeU=",
    "pom": "sha256-CTvhsDMxvOKTLWglw36YJy12Ieap6fuTKJoAJRi43Vo="
-  },
-  "xmlpull#xmlpull/1.1.3.1": {
-   "jar": "sha256-NOCO5iEWBxy7acDtcNFaelsgjWJ5jFnyEgu4kpMky2M=",
-   "pom": "sha256-jxD/2N8NPpgZyMyEAnCcaySLxTqVTvbkVHDZrjpXNfs="
   }
  },
  "https://repo.maven.apache.org/maven2": {
-  "ch/qos/logback#logback-classic/1.5.18": {
-   "jar": "sha256-PhUz0DIfiBXu9GdQruARG0FVT5pGRMPE0tQEdEsJ9g8=",
-   "pom": "sha256-1VfNKrI95KR+zocGQhYqn5Rzn80LHDE+J4MlFO4gODM="
+  "ch/qos/logback#logback-classic/1.5.22": {
+   "jar": "sha256-h18xxLTcSYCOUDSQcBohzuPnJ5gA2cdmAdqCaFNC5Us=",
+   "pom": "sha256-50vZc0HgSY7vwDzn/gY2W8MTA4URDyg6SrXk5Mx03tk="
   },
-  "ch/qos/logback#logback-classic/1.5.19": {
-   "jar": "sha256-CHLBoqFMKf/PwOQiJ7gPfpn7F6VFYnBJmsbK0NBDbxw=",
-   "pom": "sha256-oKXyFTNAIPDHpx1Lc82Gua/FTpn/im3f9yM244ugx9s="
+  "ch/qos/logback#logback-classic/1.5.25": {
+   "jar": "sha256-kxY9haCXLj1IEzha8tA3vJTu0FQsTXSrwTGDDISvBw4=",
+   "pom": "sha256-QbKhfu+iqmpT5L4jdPHTbd4bwyuch6bSrdCKEkQJnxE="
   },
-  "ch/qos/logback#logback-core/1.5.18": {
-   "jar": "sha256-hROee1e0ZPjl42Mm3YExdki+0ZnMxPmM1CWF+NdXECc=",
-   "pom": "sha256-x3JHKX1dm7ngTpLUyC51xujqviRUNokvkRQzW4t5DIM="
+  "ch/qos/logback#logback-core/1.5.22": {
+   "jar": "sha256-dWG3pSU2RhKWb/OCP4xiqBoyYnQtRVMB9HknPvVVcLg=",
+   "pom": "sha256-pvNkcaYMUESMURI07jpJs+YzuYKM7NuO111F4lq8I/o="
   },
-  "ch/qos/logback#logback-core/1.5.19": {
-   "jar": "sha256-nKcv4x4y+tJE7JM5VwRS4pYx9nt7mnKny+zXPJTcPzw=",
-   "pom": "sha256-Ff+xACOXxj5lne52QsBjTGZ/GCHf6T7HYf3LIDA0ndI="
+  "ch/qos/logback#logback-core/1.5.25": {
+   "jar": "sha256-rrhtdJk2qWCh7Il6qCH+YRq2sQXxFwrTNK5ercS9aJw=",
+   "pom": "sha256-vGGVG1GfaQkw6kUsYfHPGMTirXa/H1EHk8DXUpxXpqY="
   },
-  "ch/qos/logback#logback-parent/1.5.18": {
-   "pom": "sha256-U8PiGxI7vTijAbQNDYFAlOrUehAj0h1hPMdI1w57nGk="
+  "ch/qos/logback#logback-parent/1.5.22": {
+   "pom": "sha256-pSlOXwZyowtUHrCJIXA/luORyJAsef/+WO7Z4wzsWXk="
   },
-  "ch/qos/logback#logback-parent/1.5.19": {
-   "pom": "sha256-IWEzrZSgx3+i5Ho7ewr13T66RJClBX6dfMb4zHM8VTY="
+  "ch/qos/logback#logback-parent/1.5.25": {
+   "pom": "sha256-Hz38PNgxsihqqsWTb38lZvHLiPEuvOKZEKBYVSzxC2M="
   },
   "com/adobe/xmp#xmpcore/6.1.11": {
    "jar": "sha256-j3AzxXm5n6DZ1t3LlEiHW15LV3w1AAInjORpl9Z4tzc=",
@@ -620,116 +585,122 @@
    "jar": "sha256-5Ru0VO0I6iv8w60UfQiK0apzqZngByVj+K5QAhovyts=",
    "pom": "sha256-fqXDxPtl2ERBve2oMsDprgToozurEcr4J6tOWXtjsu0="
   },
-  "com/fasterxml#classmate/1.7.0": {
-   "jar": "sha256-y4aPIxxczrideV6gDm4bepO49Kwc4di+dt3jIt/0oEY=",
-   "pom": "sha256-ZHEa3vDskvH2zap7LqwGsuVmekppkez7i/rEZoHVuTE="
-  },
-  "com/fasterxml#oss-parent/56": {
-   "pom": "sha256-/UkfeIV0JBBtLj1gW815m1PTGlZc3IaEY8p+h120WlA="
+  "com/fasterxml#classmate/1.7.1": {
+   "jar": "sha256-zDKZ5d9PwkGA5pR3yJDQfTjbed0t7MDvIOdKmGiXwKE=",
+   "pom": "sha256-z4m9p/hn2IUOK5Ma8VEcCXX2obhVB6oL/0F5ZQHHpkI="
   },
   "com/fasterxml#oss-parent/58": {
    "pom": "sha256-VnDmrBxN3MnUE8+HmXpdou+qTSq+Q5Njr57xAqCgnkA="
   },
-  "com/fasterxml#oss-parent/61": {
-   "pom": "sha256-NklRPPWX6RhtoIVZhqjFQ+Er29gF7e75wSTbVt0DZUQ="
-  },
-  "com/fasterxml#oss-parent/65": {
-   "pom": "sha256-2wuaUmqeMDxjuptYSWicYfs4kkf6cjEFS5DgvwC0MR4="
+  "com/fasterxml#oss-parent/68": {
+   "pom": "sha256-Jer9ltriQra1pxCPVbLBQBW4KNqlq+I0KJ/W53Shzlc="
   },
   "com/fasterxml#oss-parent/69": {
    "pom": "sha256-OFbVhKqhyOM86UxnJE9x9vcFOKJZ/+jngXYbn6qth18="
   },
-  "com/fasterxml/jackson#jackson-base/2.19.2": {
-   "pom": "sha256-/779Z5U5lKd12QJsscFvkrqB0cHBMX7oorma4AnSYUM="
+  "com/fasterxml#oss-parent/70": {
+   "pom": "sha256-JsqO1vgsnS7XzTIpgQW7ZcD52JnbYXV6CXQVhvqTpjk="
+  },
+  "com/fasterxml/jackson#jackson-base/2.19.4": {
+   "pom": "sha256-oiH4cFNq9OnLxLLDiUDpDE9XgczOa3UMisMMygsxd2o="
   },
   "com/fasterxml/jackson#jackson-bom/2.17.2": {
    "pom": "sha256-H0crC8IATVz0IaxIhxQX+EGJ5481wElxg4f9i0T7nzI="
   },
-  "com/fasterxml/jackson#jackson-bom/2.18.2": {
-   "pom": "sha256-UkfNwwFyXT9n9+8EkDconVr3CdaXK89LFwluRUjSlWs="
+  "com/fasterxml/jackson#jackson-bom/2.19.4": {
+   "pom": "sha256-srOsxSG2d/MShDMHZjEmmvkPKM+no4SeP/mekZDzzyk="
   },
-  "com/fasterxml/jackson#jackson-bom/2.18.3": {
-   "pom": "sha256-8dTGrrMhGGUMgF/pu8XulA+o8s19DwT6Q2BVHponspA="
-  },
-  "com/fasterxml/jackson#jackson-bom/2.19.0": {
-   "pom": "sha256-sR/LPvM6wH5oDObYXxfELWoz2waG+6z68OQ0j8Y5cbI="
-  },
-  "com/fasterxml/jackson#jackson-bom/2.19.2": {
-   "pom": "sha256-IgBr5w/QGAmemcbCesCYIyDzoPPCzgU8VXA1eaXuowM="
+  "com/fasterxml/jackson#jackson-bom/2.20.1": {
+   "pom": "sha256-DGRn7UyMc5JSTOcDymzj7YhZbuw5DxOwwmTy+WEwilQ="
   },
   "com/fasterxml/jackson#jackson-parent/2.17": {
    "pom": "sha256-rubeSpcoOwQOQ/Ta1XXnt0eWzZhNiSdvfsdWc4DIop0="
   },
-  "com/fasterxml/jackson#jackson-parent/2.18.1": {
-   "pom": "sha256-0IIvrBoCJoRLitRFySDEmk9hkWnQmxAQp9/u0ZkQmYw="
-  },
-  "com/fasterxml/jackson#jackson-parent/2.19": {
-   "pom": "sha256-bNk0tNFdfz7hONl7I8y4Biqd5CJX7YelVs7k1NvvWxo="
-  },
   "com/fasterxml/jackson#jackson-parent/2.19.3": {
    "pom": "sha256-I9GGyNjNBgFdAixxDHFUI9Zg1J4pc7FYcLApzCYBhoI="
   },
-  "com/fasterxml/jackson/core#jackson-annotations/2.19.2": {
-   "jar": "sha256-5RZ0OjFtz4PFcv/Jy26MXowTSIDIxRVbAvezTpxdw88=",
-   "module": "sha256-MZtf0wd2wFk8yNxajX4ITkuQcJpDUGQYQqu9WfyByBU=",
-   "pom": "sha256-SVAWGuCtZsaze8Ku0S0hxleeF3ltv86Yixm40MIjpck="
-  },
-  "com/fasterxml/jackson/core#jackson-core/2.19.2": {
-   "jar": "sha256-qnfq8pKTqGjEc3IZT3xSh9d9k3CwTqJdP//B5JBLWIA=",
-   "module": "sha256-Ua8uZ3g6XXJETeajB8jj7ZMAklbNJ+ghkVVZohZcCUI=",
-   "pom": "sha256-gfatIwlG88U9gYwZ/l7hEcH6MxuRXEvajQGC5rT/1lA="
-  },
-  "com/fasterxml/jackson/core#jackson-databind/2.19.2": {
-   "jar": "sha256-ChvU6bDWcOYy1A7oxiWtN2IzUC8DwvWIm66pXQJbR6c=",
-   "module": "sha256-xgFVg0SRj0CDS7bVg4EepsiDvwaigXmkx04voYswbGg=",
-   "pom": "sha256-2KebdQK2m/JQaEwZCpiCOJImaG1dlikGdW2BzVskO4I="
-  },
-  "com/fasterxml/jackson/dataformat#jackson-dataformat-yaml/2.19.2": {
-   "jar": "sha256-gKIT59mYJEkiq3vPCTjqA+t4aOiOLQWoQHxiKMiFo34=",
-   "module": "sha256-bpyu0tDwqryZNnVPNzN+Dxc2MdahWxjE2QRpVtZ1U24=",
-   "pom": "sha256-1UeZ1Ba/pn91wvGU3IgKE1dPvVXmQCqH45NImPebgM4="
-  },
-  "com/fasterxml/jackson/dataformat#jackson-dataformats-text/2.19.2": {
-   "pom": "sha256-F5LLcfGWGg/nXi21/CckZovisBQX8LzHOee1AOIoFAE="
-  },
-  "com/fasterxml/jackson/datatype#jackson-datatype-jdk8/2.19.2": {
-   "jar": "sha256-YFX+8QdW6L0bDogHqh2IEzjGPKldWSceHaSSK5oXWB4=",
-   "module": "sha256-cJMXXvltnjxoFL59n5uQeZzGsd/JDqi8ZUVP9byleEo=",
-   "pom": "sha256-u2kaYgtZPgNo7zrOifnc1dY3VtXlvAXdyay3ih/Ny+c="
-  },
-  "com/fasterxml/jackson/datatype#jackson-datatype-jsr310/2.19.2": {
-   "jar": "sha256-lwn0Pg+lYlYz7mbbbAePsejHygIJJpa6lep4Xb8PpqE=",
-   "module": "sha256-HNFClAh9xmpIvf8+t1CZyHsK0paspR6AgMuc3yCRF6E=",
-   "pom": "sha256-sa5Nojzw/imhXWUC4XcpfAssYp3Nlpy2RFfVVLZacS8="
-  },
-  "com/fasterxml/jackson/jakarta/rs#jackson-jakarta-rs-base/2.19.2": {
-   "jar": "sha256-F/5iz/a/euqvdBNgCa9cS0mVSIxTe7bpKPcO2s7I4LA=",
-   "module": "sha256-1+OmfyY5twuE4/7bwZqTZKfMClnh7rl5lihDoARyjKg=",
-   "pom": "sha256-cuutsSEGvT1wp4JQT6g1ZL/R7oZHn5ZWPYMrnWt96rs="
-  },
-  "com/fasterxml/jackson/jakarta/rs#jackson-jakarta-rs-json-provider/2.19.2": {
-   "jar": "sha256-HijzhVX1mtRm4Kwfcu/Lu+PBDqlQyxkf/mEnEdkUAWU=",
-   "module": "sha256-M175BcDgqqDbjhhISA6Vmk1dFMhX7sHxfiKOVa6Vmj8=",
-   "pom": "sha256-1PoVgsnhpl3tFj3+T52xhaC/XcYGSmOidrToKg7CM6c="
-  },
-  "com/fasterxml/jackson/jakarta/rs#jackson-jakarta-rs-providers/2.19.2": {
-   "pom": "sha256-B2S/Gps0yugUzz8hO2oCKSBV4P0dxXOuixNfE/xre2M="
-  },
-  "com/fasterxml/jackson/module#jackson-module-jakarta-xmlbind-annotations/2.19.2": {
-   "jar": "sha256-u69EflB7FOb/s/dVxLHmD1I5nHPzM4BfNK+6Z+8XWSs=",
-   "module": "sha256-HhkceCnIbeQvm7s6uph3Gdgcs49aDZdx5nQFHka3EDI=",
-   "pom": "sha256-mRKux2ADWIe3cb5/imHAWPOSt6WClRANzzqay8nAKec="
-  },
-  "com/fasterxml/jackson/module#jackson-module-parameter-names/2.19.2": {
-   "jar": "sha256-XK/vmHWbQKQYYx6RJXkwpeMKvBYtmmkMHjZdu9rN/ss=",
-   "module": "sha256-OqrxKhsJMj016N4m7fuiqZb3UtLmR8aqNeQj8Ir8RaI=",
-   "pom": "sha256-aHbM5vRN6SArRmfQuSJhkKlmCct4Z2jLUhyQ+TjStEE="
-  },
-  "com/fasterxml/jackson/module#jackson-modules-base/2.19.2": {
-   "pom": "sha256-V6S5QhVKz4VVeikvO4O3cnMAfjxwJak5UDScL9GoYVo="
-  },
-  "com/fasterxml/jackson/module#jackson-modules-java8/2.19.2": {
-   "pom": "sha256-o8wywUW5Yr45UE+FNsrGISTry1rVAy2TC8ck/flOgqQ="
+  "com/fasterxml/jackson#jackson-parent/2.20": {
+   "pom": "sha256-tDt/XGLoaxZPrnCuF9aRHF22B5mvAQVzYK/aguSEW+U="
+  },
+  "com/fasterxml/jackson/core#jackson-annotations/2.19.4": {
+   "jar": "sha256-qyY4P6PBDA3x/9G7A12BFhwFmxr3GSfXPCRHPAWLqhY=",
+   "module": "sha256-O8Y10CJDzhXPR0SPPNEuH0jRNc91nuNimRe0itUwGM0=",
+   "pom": "sha256-6kG6JNzVdd6ygL+IlYPS2wh12xYW9kAr8MzpuxlyeWA="
+  },
+  "com/fasterxml/jackson/core#jackson-core/2.19.4": {
+   "jar": "sha256-Rmrk3E9wVPUVJfQhHfQR2aZNZcwWmZXTK/SeIOb1huU=",
+   "module": "sha256-xl2MefyKC8RQM1vPvzOVj4e3vyoI5gPBoOirhyexLfY=",
+   "pom": "sha256-hjwE2k0N052I7HQRzernB0H4GrmMTciGxc7lsaswzdc="
+  },
+  "com/fasterxml/jackson/core#jackson-databind/2.19.4": {
+   "jar": "sha256-t4HEMb6HDesL+EQh6Z53TCVqcB9LpnjfgCSPVc0W/3Q=",
+   "module": "sha256-/YuUFZlve545fZpUhIokaDu2qdqq3w7OE89hLXGuqbw=",
+   "pom": "sha256-Nrlj3dJhedQIIIFR4lrpEOIy/8Bc/SizB9FGM6fvXss="
+  },
+  "com/fasterxml/jackson/dataformat#jackson-dataformat-yaml/2.19.4": {
+   "jar": "sha256-mY5lKAbEnKWeK2QyxO3DdYDEcCy2GJ0Q5gU9C3mCwuc=",
+   "module": "sha256-7pwBtlf08SABWSPU13de5bYbBs2jBaUng4mRUYEpl90=",
+   "pom": "sha256-tvnrtjZxlRifAGn/fsJQX7Bz0I/u/MEWkEI3CMsyi08="
+  },
+  "com/fasterxml/jackson/dataformat#jackson-dataformats-text/2.19.4": {
+   "pom": "sha256-6+kV9ShaBTWeRtY65/JtsVtduWerGZTXJzpxK/VdufA="
+  },
+  "com/fasterxml/jackson/datatype#jackson-datatype-jdk8/2.19.4": {
+   "jar": "sha256-wODcMDn5o3oJmyYCg4+DPqjBXFZEWg61Rj0Mfgw1XaI=",
+   "module": "sha256-+9bh51/KMUJa05EgsGLCjmNCPuWSdERFrgvsP28vtZo=",
+   "pom": "sha256-awJnxRn1/F5oYQzUt/fKPCIv6NtYJ2d5CuXBtjMLrvg="
+  },
+  "com/fasterxml/jackson/datatype#jackson-datatype-jsr310/2.19.4": {
+   "jar": "sha256-Bwr018NFz5df94MTgFBnjmGU5buIq0iThdAxGl/LFYU=",
+   "module": "sha256-wTcqnONgOXNiSI0CZmxyPMGEJZ56SCzVebJg/Tsydh8=",
+   "pom": "sha256-UQHfr8b7F8BwSjfEWOracmFqEztyZv0mK7Hb8P4xMoI="
+  },
+  "com/fasterxml/jackson/jakarta/rs#jackson-jakarta-rs-base/2.19.4": {
+   "jar": "sha256-WCMqfNN4BFkqnFlGJA7C3ZfLK8orMr1UQ4KuKhX62is=",
+   "module": "sha256-E01TandiQHydGEOeTfwU1QsgdUlteVdTV92fWumdad4=",
+   "pom": "sha256-V14eY3q/G9jbq2y/ew6i4vY+TEviPoGmsEdlAtC71Xk="
+  },
+  "com/fasterxml/jackson/jakarta/rs#jackson-jakarta-rs-json-provider/2.19.4": {
+   "jar": "sha256-uF3sQlMdiYeH9mz0nu63Hf39X3K+Ief45M5OeHkwMdU=",
+   "module": "sha256-fAaesnAlRSdy3/3Pxsgqg4LEwIbZ9XWDa+g08DCXbXk=",
+   "pom": "sha256-KAhWqr6R63WseRpXw8IMjAPYh14sftCzoilPVpwkNMw="
+  },
+  "com/fasterxml/jackson/jakarta/rs#jackson-jakarta-rs-providers/2.19.4": {
+   "pom": "sha256-hPveJD0wcIZniAn7VgkaojM/oeV/k7epoaj3woYFsV4="
+  },
+  "com/fasterxml/jackson/jaxrs#jackson-jaxrs-base/2.19.4": {
+   "jar": "sha256-zMa8svg99AuwTFEfcVdgRQJtjZVwKnMcahItY+jHsuo=",
+   "module": "sha256-4FqFTBNWvA79nl088KNwRWkYFKUXGaMAvNu0okW4hnw=",
+   "pom": "sha256-al4C0iULCtvR4soLBlZD2oiY3vTrBmYUmYQIfNkn2JI="
+  },
+  "com/fasterxml/jackson/jaxrs#jackson-jaxrs-json-provider/2.19.4": {
+   "jar": "sha256-vP3omnomE5IDCdRZjUjUcdPTU+CzTHAECVNefGEZG9k=",
+   "module": "sha256-Zem+ml96IIc4lgQ428WFGRm22so8NnoQIIJqFcUH2vE=",
+   "pom": "sha256-IUEgrv6iANdZva9PAD+9HKHAml7EObkai1O0XeJTCU8="
+  },
+  "com/fasterxml/jackson/jaxrs#jackson-jaxrs-providers/2.19.4": {
+   "pom": "sha256-2tPDAvzQGmMndiR2/S2tKezJRs2rkCIbVUkWxhQl6gA="
+  },
+  "com/fasterxml/jackson/module#jackson-module-jakarta-xmlbind-annotations/2.19.4": {
+   "jar": "sha256-lgqQnKlHhz7kA3oPB7cir3xSuBbpRlAPVPQIMxDo7UQ=",
+   "module": "sha256-0TiGpYRQ/uj0ELVcENy9PhqHRrBgnfaCmdEUiSuFaIE=",
+   "pom": "sha256-dOjmeWRTn772xiM3M5rxsOQctaFOAwd5ZMmZUU17/tI="
+  },
+  "com/fasterxml/jackson/module#jackson-module-jaxb-annotations/2.19.4": {
+   "jar": "sha256-cB91u69gAmochfBqYcDHvXO/MhoBOfO5famrtdnPT9I=",
+   "module": "sha256-EPCDPTV53r1H3I+eR4KlqCOOjHUyB53R2KnukIe6Gv4=",
+   "pom": "sha256-SxScJEY1YkmaL67/xDRKMAfLV0acNiWVymDa7ow8Vu8="
+  },
+  "com/fasterxml/jackson/module#jackson-module-parameter-names/2.19.4": {
+   "jar": "sha256-kaHy8bWVxNXJAqfW04M1Sjupv4exm98dRz9VMG95xuU=",
+   "module": "sha256-sbFfNIEqSspoFLcb1UA7TynYqmo13VzKWy5tyVGUVHQ=",
+   "pom": "sha256-z0mvoWn/eNKS5nwQnLdLP8lGB6Nd7dmxSyQBtIQsnao="
+  },
+  "com/fasterxml/jackson/module#jackson-modules-base/2.19.4": {
+   "pom": "sha256-OWq3WMQn+X5nmNDNuBpTwzE6Di4ZftOpIAW6SD55Msw="
+  },
+  "com/fasterxml/jackson/module#jackson-modules-java8/2.19.4": {
+   "pom": "sha256-kGeaTt1w4qAbLlArdC0YgSOos6B/SDSfnP7stS0kXE0="
   },
   "com/fathzer#javaluator-parent-pom/1.0.1": {
    "pom": "sha256-YRV0qFwGU9vwoDS7iJ9LrCZr0oZz6EZ2w2o6TNqWLfg="
@@ -741,10 +712,27 @@
   "com/fathzer#parent-pom/1.0.8": {
    "pom": "sha256-zRQ6tSZOnHOx0gQmT1GKVaAZpmgdV/J5C+s9s90sPCA="
   },
-  "com/github/ben-manes/caffeine#caffeine/3.2.2": {
-   "jar": "sha256-x0psciId+3brkvK7QBCOpWGn2i8xXcOx5kr6jwd/IQw=",
-   "module": "sha256-oD7s/Xs/XQSmZSw4yT1xFDCnSfx/+OwKpN7janRJwDE=",
-   "pom": "sha256-OQTfB3fF2aYILhfKOiaSseoGGtTpOjomkAIRbrGsq2I="
+  "com/github/bbottema#jetbrains-runtime-annotations/1.0.2": {
+   "jar": "sha256-WYh7wpCZgU9OK8QiD55I7iVGJnWrBQktFUO04HegCZE=",
+   "pom": "sha256-qrsMB/zDjVka9DKf5/odgN17QmKPhu7jHWTAKpuBaQM="
+  },
+  "com/github/bbottema#modular-project-parent/1.0.33": {
+   "pom": "sha256-65egrGDDBJyk/Z/YU3U6IO2cfvJcW55eSn6LDTfSsIY="
+  },
+  "com/github/bbottema#rtf-to-html/1.1.1": {
+   "jar": "sha256-pkB+n4nKeHgoJCI2X/ePVqh2AZo+uILhLpMHkAerZ2c=",
+   "pom": "sha256-QGt+t8FH1Y0m/ITgt2Lb8RUXCUqgJeOK2z+dm2onegQ="
+  },
+  "com/github/bbottema#standard-project-parent-nodeps/1.0.1": {
+   "pom": "sha256-k3SY87j3zHGXmg24Lz/6Jo1XrUcd5CY/QLpBg+w7Toc="
+  },
+  "com/github/bbottema#standard-project-parent/1.0.45": {
+   "pom": "sha256-82UcPwY1/shGNuzoVR84ewe0C3IsMI/Xi9r3A3EJsKc="
+  },
+  "com/github/ben-manes/caffeine#caffeine/3.2.3": {
+   "jar": "sha256-ynDJCl0c4VEYgM6ck9StIhCPYREdPa+R61J2K1cb0Xk=",
+   "module": "sha256-jZo7mA6b1wQS7jObJFYxNhezuK4uhon5s8vwZAzVjzw=",
+   "pom": "sha256-n3BPkIN5e099DB1chV00zSaNVEzwa0KD1c5CiKz8nuA="
   },
   "com/github/jai-imageio#jai-imageio-core/1.4.0": {
    "jar": "sha256-itPGjp7/+xCsh/+LxYmt9ksEpynFGUwHnv0GQ2B/1yo=",
@@ -754,39 +742,29 @@
    "jar": "sha256-B/tuOjBAEiuEbF5SUgAzF1wyUeLsiDDfgvh8sh84i7E=",
    "pom": "sha256-jQd0KBAHliclrx93swfN6BbP1+4loQxTI3nW41ZMvh4="
   },
-  "com/github/junrar#junrar/7.5.5": {
-   "jar": "sha256-4BuUlofipbTGgBHBcCql0syObEWGVqwskWWLac67G7M=",
-   "module": "sha256-MN6tDcEK8MzjOqrkn/l21sIvsbOImoZdOoXjfHKbogo=",
-   "pom": "sha256-eLkOtUPiaTa9zzpOq5cAazwdVk2b+9660FyMbAj4GYY="
+  "com/github/junrar#junrar/7.5.7": {
+   "jar": "sha256-oF3kHF89iOFxGuTI6tDzQtuH2WvyaUQUPl/qnlT47J4=",
+   "module": "sha256-xRIQlzZfYkaFCPSoRDHRW9Y8zkk/BVVjC0WRmdU25LA=",
+   "pom": "sha256-fVVZKxnAgUHGw4KjR4K1JEV7tVaoqWj8pM4rSUEgdhc="
   },
   "com/github/stephenc/jcip#jcip-annotations/1.0-1": {
    "jar": "sha256-T8z/g4Kq/FiZYsTtsmL2qlleNPHhHmEFfRxqluj8cyM=",
    "pom": "sha256-aMKlqm6PNFdDCT5StbngGQuk1aUhXApZtNfTNkcgjLs="
   },
+  "com/github/virtuald#curvesapi/1.08": {
+   "jar": "sha256-rZWwi4u/nX0X5eAIFImPojMk8yvFti8aN4AealbOAHk=",
+   "pom": "sha256-Ny4ZrFGNWM5atVPKgDiMf+mSDFVU0TYtGGRabdvF0SY="
+  },
   "com/google/code/findbugs#jsr305/3.0.2": {
    "jar": "sha256-dmrSoHg/JoeWLIrXTO7MOKKLn3Ki0IXuQ4t4E+ko0Mc=",
    "pom": "sha256-GYidvfGyVLJgGl7mRbgUepdGRIgil2hMeYr+XWPXjf4="
   },
-  "com/google/code/gson#gson-parent/2.13.2": {
-   "pom": "sha256-g6tSip1Q/XauuK1vcns+6ct2ZYYlV3TtFsqMTHbZ2s0="
-  },
-  "com/google/code/gson#gson/2.13.2": {
-   "jar": "sha256-3QzhtVo+0ggMtw+cZVhQzahsIGhiMQAJ3LXlyVJlpeA=",
-   "pom": "sha256-OqBqp8D5rwkpYaQtCVeOQyS+FGNIoO5u1HhX98Jne3Y="
-  },
-  "com/google/errorprone#error_prone_annotations/2.40.0": {
-   "jar": "sha256-v6d+SSJum9KsesG8SjxwQwB48ubNMMjgYV1sJdiugY0=",
-   "pom": "sha256-GI+AyOrAS0CvdrRdA90dCjk5IOP6DEglL05u8YcojK4="
-  },
-  "com/google/errorprone#error_prone_annotations/2.41.0": {
-   "jar": "sha256-pW54K1tQgRrCBAc6NVoh2RWiEH/OE+xxEzGtA29mD8w=",
-   "pom": "sha256-oVHfHi4LSGGNiwahgHSKKbOrs5sbI5b2och5pydIjG4="
-  },
-  "com/google/errorprone#error_prone_parent/2.40.0": {
-   "pom": "sha256-HGt0MRxgFPj9aMjdHl9h3bVEz/LHQ8JyTbf4LXLd5Is="
+  "com/google/errorprone#error_prone_annotations/2.43.0": {
+   "jar": "sha256-SCcudcFuH3vce9GVKcys1e4XBARwHX9aI0QbtYR5V/U=",
+   "pom": "sha256-T2uIia+o3r2+Hj/ipfjmbiIWygtWPya05UE4cw7s3IA="
   },
-  "com/google/errorprone#error_prone_parent/2.41.0": {
-   "pom": "sha256-xTg4jXYKXByY3PBvbtPP5fEaZRgn21y9LtgojHlcrUI="
+  "com/google/errorprone#error_prone_parent/2.43.0": {
+   "pom": "sha256-u5LEWE0CEb1ZvspPsnYXD13FD+NGFG6TV40tqyYDPhA="
   },
   "com/google/guava#failureaccess/1.0.1": {
    "jar": "sha256-oXHuTHNN0tqDfksWvp30Zhr6typBra8x64Tf2vk2yiY=",
@@ -810,12 +788,12 @@
    "jar": "sha256-Ia8wySJnvWEiwOC00gzMtmQaN+r5VsZUDsRx1YTmSns=",
    "pom": "sha256-X6yoJLoRW+5FhzAzff2y/OpGui/XdNQwTtvzD6aj8FU="
   },
-  "com/google/zxing#core/3.5.3": {
-   "jar": "sha256-jYBkwWNv2u9xid2QVcfVmVColAoS8ik5VkRuw8EJ/YI=",
-   "pom": "sha256-2KEui/aQVOKt0j15U0FOrv3azskwFAqNFE0frJ5it98="
+  "com/google/zxing#core/3.5.4": {
+   "jar": "sha256-cd5diTQbX89d2J2n9E6E2CXQ4ITN8+x3yaviaw8M6xM=",
+   "pom": "sha256-UCxzaK6GnxVCjAIKJDLuyd3nQ2RU8+3RgW4NSz0GCb8="
   },
-  "com/google/zxing#zxing-parent/3.5.3": {
-   "pom": "sha256-W7ilpDmBxNwQl6QUy/tMHUvP5C9yLSOgA8RdixuNTe8="
+  "com/google/zxing#zxing-parent/3.5.4": {
+   "pom": "sha256-kTPzIthhAcXEeMCOo9ZzTcN2Qjk33asaoqBqriT8hck="
   },
   "com/googlecode/owasp-java-html-sanitizer#java10-shim/20240325.1": {
    "jar": "sha256-5GN/udglwjZ31FJqsf9YEXcC5Uww0mCgR86hCpO+GpI=",
@@ -865,6 +843,10 @@
    "jar": "sha256-8cVdgKksjs/j8V+3F4XVsVbzZ0y1ua1V3P03j/7tKWA=",
    "pom": "sha256-jDRlqCORTWd4BEK/+OtBsTc7kbvH5dHmXD1aQYJYsqE="
   },
+  "com/pivovarit#throwing-function/1.6.1": {
+   "jar": "sha256-O3MmtYWN8SDCirMf48n6zO4qRIJrstTQMZdmPaLg/LQ=",
+   "pom": "sha256-kllb2UMPmFO5eeXJX57B0qacsVRlZxypBRrZoBGO/Ao="
+  },
   "com/posthog/java#posthog/1.2.0": {
    "jar": "sha256-gnEBAD2F9li1yqwPI4IQ/ySEhjR+qVSd6kvBPHWfYao=",
    "pom": "sha256-YIqAJ1xuFdnIJ7i/5RZw0LCqjy6jsgd5xT2vokFoTLo="
@@ -872,37 +854,51 @@
   "com/querydsl#querydsl-bom/5.1.0": {
    "pom": "sha256-iFPc4TLJ7OTClcf01PPCgy7uDX1EkwhwwGZvpyBDylY="
   },
-  "com/squareup/okhttp3#mockwebserver/5.1.0": {
-   "jar": "sha256-G2borGTkZvmZEIc18LmJimnMcC72fkw4/kCbIMiFFZ0=",
-   "module": "sha256-ipcclyF1DeyXnSSki8HHRh8YDtlaLVtznf4Vi1nG19E=",
-   "pom": "sha256-yS6Pf5detLm1QxVvSvLBvOk+6E8WYEqd2gC/SoaKMKc="
+  "com/sanctionco/jmail#jmail/1.6.3": {
+   "jar": "sha256-UAb4KCUzolW/ppfm9+TSKrF0TMkEOil1nxzGZ9y0Vo0=",
+   "pom": "sha256-vKSflPg+nEy9zfObZHrFdYPT/EoCKT+4xNSYVRbrgDQ="
+  },
+  "com/squareup/okhttp3#mockwebserver/5.3.2": {
+   "jar": "sha256-YWSleDrLhyePQu8FgdLeIivWvMAKLoM2EbLt3wx7hmk=",
+   "module": "sha256-uqNAc4hEPDjUE9c1Zb6t0sRdeo4m1Z3NS5tjGGEszx0=",
+   "pom": "sha256-q0wFude2miASzwj9OKY6SQAo5WBOz9nUiKMpqLnr4PY="
+  },
+  "com/squareup/okhttp3#mockwebserver3/5.3.2": {
+   "jar": "sha256-U6bgJOzCs/RdBNCFFhxsEFJqNEuAvz8NTmoTwzwYOZg=",
+   "module": "sha256-wHs6vnCQyNGahnU/ElH6u4ga+UpII0lJRSBGfO3fbAc=",
+   "pom": "sha256-3Gj7EdyxhQStdCKBAbC112zdiZjeyQ0Xt6A0/eMnUQc="
+  },
+  "com/squareup/okhttp3#okhttp-bom/5.3.2": {
+   "module": "sha256-PyzA7BirvlOJ75mNXDGEGFoi9ydXCeVMW8H9SVZbzWI=",
+   "pom": "sha256-dz+x8d3Vv5es1v6shIybmaE8G/GJgQCfofnqr5jnJ9A="
+  },
+  "com/squareup/okhttp3#okhttp-jvm/5.3.2": {
+   "jar": "sha256-x3H0gHW3Y/bDIgVeIRKalLfeTB+vP49YrOMgsMlRejA=",
+   "module": "sha256-ORMM9gZSgNkN4ugnNQwxcLtV6y9INcK0QW87g7Hxq4U=",
+   "pom": "sha256-ruhxl7v7LXQktiQdMA6wy/+xhEycqwEpyuU5BAizP6Q="
   },
-  "com/squareup/okhttp3#mockwebserver3/5.1.0": {
-   "jar": "sha256-Wnoe9KCQVGrYxHTgAgAsRCIDkXOX2H4iTO0IJs6BjBs=",
-   "module": "sha256-9bxywtyX2KN8ZYB2qcHeGszRz+2KH4DCbDaED5rUaWo=",
-   "pom": "sha256-QshrUsh8YTGnUZqsLR2fqKoJ9I0iqwXy4SbcODrxDkM="
+  "com/squareup/okhttp3#okhttp/5.3.2": {
+   "module": "sha256-C3d0IDpza10i/EW1IuySe74skEh91YZbZOV+AGBeRxE=",
+   "pom": "sha256-+Uc3LE3YSPdSrvaDfRUXRhxETB1Dr1rrFebyvXN7sHI="
   },
-  "com/squareup/okhttp3#okhttp-bom/5.1.0": {
-   "module": "sha256-Q4ZC6S5XAws0WG7Sk7jRHaZ57+gAdFzka3bWE62TAjM=",
-   "pom": "sha256-8kla1GUhJpF5geGuSSIezJ3ctP47vCB75h1B69zqB4M="
+  "com/squareup/okio#okio-jvm/3.16.4": {
+   "jar": "sha256-IZa5k800272Rnn4B9XpHgbWL7oD4YQYWPih8IDQ6lqc=",
+   "module": "sha256-kAjVopVKBoxoSCdPbuvf9IsUpw28aT0zAuCMVwzKAy8=",
+   "pom": "sha256-ZnePTQWXvOY/kewADFdcwCmzIB990JLLgIh1FVs+hqE="
   },
-  "com/squareup/okhttp3#okhttp-jvm/5.1.0": {
-   "jar": "sha256-pqrH8V08LDy9Kvfs9W+XQHFkpgSy24eVKZUOMc6mmbI=",
-   "module": "sha256-sulz7WEYTDMNpU5+YuW6STQLZkh1x8PiLfjvSWB8TXA=",
-   "pom": "sha256-aNCp1oSYz/jQM+gJUKihDamZiE6Y07RMiNDpsAUd4nA="
+  "com/squareup/okio#okio/3.16.4": {
+   "module": "sha256-yEQahybbGk+dTzngaOu0LfalnWR+MqnGHBW1OQ7VklI=",
+   "pom": "sha256-CPvpfh4ugVoUyvFv9ayHCFEb713ec51gwHE5UYdtomM="
   },
-  "com/squareup/okhttp3#okhttp/5.1.0": {
-   "module": "sha256-9Lg+E7Rr8Q9cccDL82M54X4ttXZwDaNElfulX063g24=",
-   "pom": "sha256-hwO2W8qKgsj6H3DHt4FTtAx5FrKQUS/PmA5/IaZQpzc="
+  "com/sun/activation#all/1.2.0": {
+   "pom": "sha256-HYUY46x1MqEE5Pe+d97zfJguUwcjxr2z1ncIzOKwwsQ="
   },
-  "com/squareup/okio#okio-jvm/3.15.0": {
-   "jar": "sha256-SD3Dg7EEnSIIkjIqDWpDCEJfCbsFtIxD1Oqp/4KxzRY=",
-   "module": "sha256-mJRUqUrvvClwMoiPE1rNoUqf+0aWDn2EYDkl0mkkHuc=",
-   "pom": "sha256-B45C9oykYT/yWX+8VUHFzleM3MSIOdqJ2nynYFGL+3k="
+  "com/sun/activation#all/1.2.2": {
+   "pom": "sha256-GXPUmcwsEmSv8tbQUqHHFq5hPQGK4cL2EN1qTRwkV44="
   },
-  "com/squareup/okio#okio/3.15.0": {
-   "module": "sha256-EWgmBmzrTTM2p05xcqM3UWF+w0S8UKNPmbDSSVmko50=",
-   "pom": "sha256-LXN4VBFATurDLwRzouB6sVFrmFCpKAzGGgi0eXkMzPg="
+  "com/sun/activation#jakarta.activation/1.2.2": {
+   "jar": "sha256-AhVnc+SunQSNFKVq011kS+6fEFKnkdBy3z3tPGVubho=",
+   "pom": "sha256-qMk3RQ+E9jf2JJI7o5OSv2RcLV6y/8ehgh1/LoVWECg="
   },
   "com/sun/istack#istack-commons-runtime/4.1.2": {
    "jar": "sha256-f9Z5I2H03QD4xWr0ogzswAZt7qSo897Dg0ivI/wilu4=",
@@ -911,81 +907,118 @@
   "com/sun/istack#istack-commons/4.1.2": {
    "pom": "sha256-2Ig+twNkcB2uDjdEnIj9knUResPYYEDonxvj6dR+nJ0="
   },
-  "com/sun/xml/bind#jaxb-bom-ext/4.0.5": {
-   "pom": "sha256-vDnKsUxxStmKeyoG96ybM3bgeVVCaa03KhfXEd9Yp6E="
+  "com/sun/xml/bind#jaxb-bom-ext/2.3.0.1": {
+   "pom": "sha256-2st00NRWjme960rZRtWmhfDLp/COwkfEweElPh3fkD0="
+  },
+  "com/sun/xml/bind#jaxb-bom-ext/2.3.9": {
+   "pom": "sha256-kwMiZTP4GVbBgWfnyJSRqgCkZe2tL+BfRFMamip0sco="
+  },
+  "com/sun/xml/bind#jaxb-bom-ext/4.0.6": {
+   "pom": "sha256-zhXoVkQ5YK0sITuZqOB+9dQASf8fPw64g4SN3c4lDBM="
+  },
+  "com/sun/xml/bind#jaxb-core/2.3.0.1": {
+   "jar": "sha256-0uy6Y2FfMXoR+1XGRo9qlID2QRwQlR2Ygbr9mpqNBGc=",
+   "pom": "sha256-7nu3T0L9xNsQ48ycaMDptb6vjrs2zOkdSVtHmwJsaqs="
+  },
+  "com/sun/xml/bind#jaxb-core/4.0.6": {
+   "jar": "sha256-IrfpPp4lzxJk/UNuD/qlS7BaqLB2rL7hpTJThsuPgLg=",
+   "pom": "sha256-JsWDoDxWvFvuz2JTC+xhVNjCJ6+IUFaDp7LYQ6tl19Q="
+  },
+  "com/sun/xml/bind#jaxb-impl/2.3.9": {
+   "jar": "sha256-O6QuH+ZwvJ0EQJ8kk/VILclsrCHKoRrbJ7iX5XOG/vY=",
+   "pom": "sha256-WZx8WWdz9eMs3NnhfWQfGwRTyGiJwdv8HaYWcZKZ8XM="
+  },
+  "com/sun/xml/bind#jaxb-impl/4.0.6": {
+   "jar": "sha256-YxbzT4Pa5/muUlzwLtFAmKZN25wI8O8Y6sZoR5o8HpM=",
+   "pom": "sha256-4CUFB7MceAz2rUjqNh18UZANdNZ0ASjKKzTLAyyyfnw="
+  },
+  "com/sun/xml/bind/mvn#jaxb-bundles/2.3.0.1": {
+   "pom": "sha256-nXBSZsDwFpXYl7Z0ZRFZhLOptkhwh6uk7OHXmKbDRPg="
   },
-  "com/sun/xml/bind/mvn#jaxb-parent/4.0.5": {
-   "pom": "sha256-xrVu/pzFnzx4NT0oTFXo3PFivoX4IrJs+BAjxvkI9/c="
+  "com/sun/xml/bind/mvn#jaxb-bundles/2.3.9": {
+   "pom": "sha256-ei2aE5RfUHHWt/F2QhaCy2zwwHD1bUSveCsYPvzRpUQ="
   },
-  "com/sun/xml/bind/mvn#jaxb-runtime-parent/4.0.5": {
-   "pom": "sha256-/nf5B+HRRTqtaa92NX6tEKXkkzyKkI9XqZ2ncTBw00A="
+  "com/sun/xml/bind/mvn#jaxb-bundles/4.0.6": {
+   "pom": "sha256-5MGds/pBfMHXXsMzNB11PsGMRiupvHTycFAIwVym/5Y="
   },
-  "com/sun/xml/bind/mvn#jaxb-txw-parent/4.0.5": {
-   "pom": "sha256-yu7EM19YqOOcl+oK6JvqnCtJro2bD82SUjjgKNOESU8="
+  "com/sun/xml/bind/mvn#jaxb-parent/2.3.0.1": {
+   "pom": "sha256-HTZll9d7BzRIOZy9o10aziXtohPFk3FN1rHmdCqhYuI="
   },
-  "com/twelvemonkeys#twelvemonkeys/3.12.0": {
-   "pom": "sha256-ttCYdPvd2bslDReBepMe+OCTvBjnQob/BrBAVBmAxzA="
+  "com/sun/xml/bind/mvn#jaxb-parent/2.3.9": {
+   "pom": "sha256-t3AtUt4ExzUHxrP7BqgtjH4/JSGVDhPdJii0OSUhebY="
   },
-  "com/twelvemonkeys/common#common-image/3.12.0": {
-   "jar": "sha256-YqOCHHJPrf2jRsHi2DsMUGoMQHS+JppSv04xksfdkrw=",
-   "pom": "sha256-Mvxj0YSlsUAz7Z6uKPTH91cL6IUMZ+80q1DIpb3qlX8="
+  "com/sun/xml/bind/mvn#jaxb-parent/4.0.6": {
+   "pom": "sha256-zoPvIwG7pz/ZfbGSz/SaqCstSaA3JM7XyKZsdaDFl9s="
   },
-  "com/twelvemonkeys/common#common-io/3.12.0": {
-   "jar": "sha256-v6z+sCrKxH2/0fqwAC6uymVUfQQklJi2VDIMng/fZkc=",
-   "pom": "sha256-X7G3pgrtAmv+FsK7u0MDlUfe3Q1OYT6AEnuTtKLFY1k="
+  "com/sun/xml/bind/mvn#jaxb-runtime-parent/4.0.6": {
+   "pom": "sha256-HFffRRHcxHkQTZNb0ntpoi1LNLpjKSIhbxtwYquLf9A="
   },
-  "com/twelvemonkeys/common#common-lang/3.12.0": {
-   "jar": "sha256-XGXlBLW2TYBoPg+nCh3RVN2D1N59o38h6VD1qcA7xm0=",
-   "pom": "sha256-nFFSKc9KTl73IdpjR/+hm5wCetXeEHmQWUBdf6MtjVI="
+  "com/sun/xml/bind/mvn#jaxb-txw-parent/4.0.6": {
+   "pom": "sha256-ObTY7GM3l0Di+zGP13zuOG65h8IzTW5famTs5hTDj+M="
   },
-  "com/twelvemonkeys/common#common/3.12.0": {
-   "pom": "sha256-2prJlYu3TvpH0EAuhjHAw4djh0qVMDcP9X8HMTLJVv8="
+  "com/twelvemonkeys#twelvemonkeys/3.13.0": {
+   "pom": "sha256-NlRZJ4e3l5aOgisKKa45i7v6Ld11/24ndNTXW3MKu4k="
   },
-  "com/twelvemonkeys/imageio#imageio-batik/3.12.0": {
-   "jar": "sha256-7m/k8B3FWHSK7NzZRUuDwlIHHfgH6IrduUjDPDdpGNI=",
-   "pom": "sha256-5j2QijOTi4hW9gsc+MDEqZsCfs+eT+VNK7xblbBR458="
+  "com/twelvemonkeys/common#common-image/3.13.0": {
+   "jar": "sha256-4P1PA3agAAQTbWd1MCajnOeFdxs3xGRuWYOal7oLHKI=",
+   "pom": "sha256-l6myt8Us2bYFfU2LebMLOxy3iQKKXGF48636F0t1by4="
   },
-  "com/twelvemonkeys/imageio#imageio-bmp/3.12.0": {
-   "jar": "sha256-yC7hwozQ8ulxIlfJQumWbpJKiETrQ0c00R4qyESxN98=",
-   "pom": "sha256-f5bo3Qb81rFUkyal21hSz2S+0mFpXt7PzXlR/AFH3OY="
+  "com/twelvemonkeys/common#common-io/3.13.0": {
+   "jar": "sha256-aF21OumAFHgPxwEduZPjj3opeROGOqxoaiy4O5sprvo=",
+   "pom": "sha256-DeMb3FDUbK1KqCCWgSyt1wqtg0A38yynxE7rjWKdb3A="
   },
-  "com/twelvemonkeys/imageio#imageio-core/3.12.0": {
-   "jar": "sha256-NMb5G/OyF+0BFbzoKDI4+9AmRWKqaCtCJqOWDQ7emBU=",
-   "pom": "sha256-N9att80pHm9n9inza8bpGiV6VFjj7lgf7BJ/aZIYG3g="
+  "com/twelvemonkeys/common#common-lang/3.13.0": {
+   "jar": "sha256-jzd0tc5eU8f9OHmjuCgRgvzACOu3rGnvsJaRDsZtmZA=",
+   "pom": "sha256-AlU6tvGXrdBPa4asQy4jR5PkBnayJLZK2CH2XuuVcG8="
   },
-  "com/twelvemonkeys/imageio#imageio-jpeg/3.12.0": {
-   "jar": "sha256-/GL1198E0a8n3H5bdOpfk8I7EBMGTd1OdIedcJqdhZ4=",
-   "pom": "sha256-wvUpr7RBT5ksNy7InUwRucYqluw6jegRgFos1y1kP/4="
+  "com/twelvemonkeys/common#common/3.13.0": {
+   "pom": "sha256-KS9sDWc8svAqLoDAVbODsdVQC9bb2RfjdG3mSTUPB7Y="
   },
-  "com/twelvemonkeys/imageio#imageio-metadata/3.12.0": {
-   "jar": "sha256-eX0Ca2fQfm1esAoatTpVrKq2+Apxxe4yVXIJPrkMDKo=",
-   "pom": "sha256-kIUqjzz4kZBqjShwC8/EQ/EZd1iEbm7lZR1pHBNCrpw="
+  "com/twelvemonkeys/imageio#imageio-batik/3.13.0": {
+   "jar": "sha256-ABpkgvMtErpi8RfTZUpMKO/q/w+kBTbXiwrX7y/YHmU=",
+   "pom": "sha256-XgZtgRmdoM6r+fTrSUbV7PdDB4kN6DkC1O90TtcJvOI="
   },
-  "com/twelvemonkeys/imageio#imageio-psd/3.12.0": {
-   "jar": "sha256-5JHRV29RfoJ7QF6kDixPCtgN3Z8Z8N1Ths7ujU44BrA=",
-   "pom": "sha256-qkA91Ia3q5x8CaQ4Ft3kRP/A2xjb10GqaxxtPkbFBuU="
+  "com/twelvemonkeys/imageio#imageio-bmp/3.13.0": {
+   "jar": "sha256-3mn3DCLbDM/UnftAQhNeyCShog3d6Q2dEZmPUSqzoBo=",
+   "pom": "sha256-1EP75d4YR9eWszl0boro/kSGXGNdgk5K7vmW3fAMS2o="
   },
-  "com/twelvemonkeys/imageio#imageio-tiff/3.12.0": {
-   "jar": "sha256-Aaxjgd4slWA8s8FcOxOW4o98PfEKn/VbAXw2ZjqdtFU=",
-   "pom": "sha256-avhVDUjIV5T6hW0LxeFbLpB8l6h0YV+t8qIQ/yRFHeQ="
+  "com/twelvemonkeys/imageio#imageio-core/3.13.0": {
+   "jar": "sha256-OWa02t2fdWn7milfqiPPUezLKthFTsyD/CtRSOniTWg=",
+   "pom": "sha256-Dc76SJv/QJ5VE32pgRyqDNMgNMs6lPPWGPzvffXk0XU="
   },
-  "com/twelvemonkeys/imageio#imageio-webp/3.12.0": {
-   "jar": "sha256-Q9xEfM/jTFxcb10xGQJw4fm/ZfYDddaXriqP9DNGhSY=",
-   "pom": "sha256-YciGwb7ZmY5w46JD9w11sWV7CIAgf+FdOgbEh7LhQfg="
+  "com/twelvemonkeys/imageio#imageio-jpeg/3.13.0": {
+   "jar": "sha256-cX3cR0Y1XdfjeprhYhPqL3tnAfGEDXgisUmcM9YTI6I=",
+   "pom": "sha256-GVYy0IpNPv7/Slb4jiFLunhXiuWXhmD1y+XH8N8BTfk="
   },
-  "com/twelvemonkeys/imageio#imageio/3.12.0": {
-   "pom": "sha256-ZI62q9rpluXh0kjqy1Gk3LYD4uwnHK6Mjh8PnLpK+Pk="
+  "com/twelvemonkeys/imageio#imageio-metadata/3.13.0": {
+   "jar": "sha256-5bOj8I0Mp/oZzxe0dsvob8lXyj8Dzry7Y7rmzu7r0xM=",
+   "pom": "sha256-H4Ykm2waW1lmP55QGdSWBLfkJD/issg8Nuqfb8orD7c="
   },
-  "com/unboundid/product/scim2#scim2-parent/4.0.0": {
-   "pom": "sha256-o9YzwXQew9r99i1evD5ghBReUrO6MSUREddRSZYsL6A="
+  "com/twelvemonkeys/imageio#imageio-psd/3.13.0": {
+   "jar": "sha256-cyvuJX/GDG/mTThxLKBuQ754yw1tBAAxzY3vsN4itEI=",
+   "pom": "sha256-IWx01XRmoSlg5Mwqyk7/fhK+cgeWEQd5Km28coPT62w="
   },
-  "com/unboundid/product/scim2#scim2-sdk-client/4.0.0": {
-   "jar": "sha256-sEFKJ70F8vPfpJBFJv/K/NVra+yEf4J13a/lCwTYeVI=",
-   "pom": "sha256-ldZaPxEMv5wIi4pzDfzKe1BBVW3SCNf+5whRWfekA8I="
+  "com/twelvemonkeys/imageio#imageio-tiff/3.13.0": {
+   "jar": "sha256-KuEKykgB9/A5ZI1b4vfSEBIo09tUgcmSrUODpyVLTCI=",
+   "pom": "sha256-PGjxqH1Ib3eMrXhtUKixPq/3bXTpxBvvvNzPfNYXpK8="
   },
-  "com/unboundid/product/scim2#scim2-sdk-common/4.0.0": {
-   "jar": "sha256-E1UnLOm8lOhS6tweMUN+audxMNQx+DLpWABg9mJyY64=",
-   "pom": "sha256-1cOhULJJCJ1AVVuWVEWCHft0eW/ulQ9zyoNt5FPjmJE="
+  "com/twelvemonkeys/imageio#imageio-webp/3.13.0": {
+   "jar": "sha256-TeEv/BFp4dHcdW+HhpAmuk1ZjxqYKH1k0LQfyYJ8PKw=",
+   "pom": "sha256-jHLdFQbK6ywZil5kwREL2iud+BPz1PIQs4FyCzQy5rY="
+  },
+  "com/twelvemonkeys/imageio#imageio/3.13.0": {
+   "pom": "sha256-qiWYBcCCsAlxcP6fo80oIPzL92tJ4N0ynNCLqvEu1L8="
+  },
+  "com/unboundid/product/scim2#scim2-parent/4.1.0": {
+   "pom": "sha256-1t5b3RmLNB8NJKaW8TA0CzIen4QY69hraSwo+oGL57I="
+  },
+  "com/unboundid/product/scim2#scim2-sdk-client/4.1.0": {
+   "jar": "sha256-WPa7cpY329AfHMOV6LlC24hqo7tkgy0WHBfd3vDNUjo=",
+   "pom": "sha256-/fOJzG1m6VjQ744WYXCjyAH0R8CvnpbjBP48g5avnl0="
+  },
+  "com/unboundid/product/scim2#scim2-sdk-common/4.1.0": {
+   "jar": "sha256-3skr01g4zUatinwO+Ise8Gltw9H/Vad72tZs1QLNrlY=",
+   "pom": "sha256-t7F8j7N69V92MqDb3NtW8nAtDOrpeoTtyMbjOmV7yBA="
   },
   "com/vaadin/external/google#android-json/0.0.20131108.vaadin1": {
    "jar": "sha256-37e64vQEz+C3K00jlEaYy3FrdmUXGBKgpND1kmwPrHk=",
@@ -1082,6 +1115,10 @@
    "jar": "sha256-cJ83jAV1YoCTnOUPwbHxpTu44YmdwbJJ8h8ScDZAtIs=",
    "pom": "sha256-JE7+AJ71MAutMI3kGMspCD3ieMELroFsWdqqKBmB/OU="
   },
+  "com/zaxxer#SparseBitSet/1.3": {
+   "jar": "sha256-92uFrbDAByGuJnt8/eTaf3HTEhzCFgyfwAwMifjFPIo=",
+   "pom": "sha256-EY1n40Uymhjf9OvRVX+V8MCrS0y51nh0nWZvkjAAF2g="
+  },
   "commons-beanutils#commons-beanutils/1.11.0": {
    "jar": "sha256-nkS6aOyaPyEob6Kou7ADtzXA9pEBu0MUS3n0+KqnRwk=",
    "pom": "sha256-z/nqsddRJkvXdbbj6+0WUHlMrJzYvhxBa0jjpcYTnZM="
@@ -1098,17 +1135,28 @@
    "jar": "sha256-7urpF5FxRKaKdB1MDf9mqlxcX9hVk/8he87T/Iyng7g=",
    "pom": "sha256-1dgfzCiMDYxxHDAgB8raSqmiJu0aES1LqmTLHWMiFws="
   },
+  "commons-io#commons-io/2.15.0": {
+   "jar": "sha256-oyja1zCSHRl7apsZXf+gDkHJdMLayP436E0xcGvKd5I=",
+   "pom": "sha256-KX6FthV950vWVQsa9fRpZTWy6nbYBenrIwDPBtzE+5w="
+  },
   "commons-io#commons-io/2.19.0": {
    "jar": "sha256-gkJokZtLYvn0DwjFQ4HeWZOwePWGZ+My0XNIrgGdcrk=",
    "pom": "sha256-VCt6UC7WGVDRuDEStRsWF9NAfjpN9atWqY12Dg+MWVA="
   },
-  "commons-io#commons-io/2.20.0": {
-   "jar": "sha256-35C7oP48tYa38WTnj+j49No/LdXCf6ZF+IgQDMwl3XI=",
-   "pom": "sha256-vb34EHLBkO6aixgaXFj1vZF6dQ+xOiVt679T9dvTOio="
+  "commons-io#commons-io/2.21.0": {
+   "jar": "sha256-fWQ6Kv6osFi3YqpvuQ5bJW9scpc5+LN4TDNw3cYJ6I0=",
+   "pom": "sha256-rkd5XnIYA+yP8d7tdL4oqBGgJxO9WjqwrGfCtYy2Nas="
   },
   "commons-logging#commons-logging/1.3.5": {
    "pom": "sha256-zPSjA0b1AnuUlqvVYpCsJtFZq/K+ZN8SZWEdyUALnWg="
   },
+  "de/rototor/pdfbox#graphics2d/3.0.5": {
+   "jar": "sha256-IYxv17XIwBB2LXvITt7vVc9e59mx+W/lMui/yhGbvl4=",
+   "pom": "sha256-npNlUiowvmJ9kyZg4wbc8qJpsgI3VpBMPqUoTJRiGJI="
+  },
+  "de/rototor/pdfbox#pdfboxgraphics2d-parent/3.0.5": {
+   "pom": "sha256-QxUw0YHxDCl4X41fpxNi39GmMu04JjaLBwLHOvBkoKA="
+  },
   "io/dropwizard/metrics#metrics-bom/4.2.15": {
    "pom": "sha256-jeCq6KvWprh1x3JJoC2oHVFOTaKIBG/6+OFYEaPywp8="
   },
@@ -1145,46 +1193,41 @@
   "io/jsonwebtoken#jjwt-root/0.13.0": {
    "pom": "sha256-1RQ/LH01XhRXBmg0cgHHGj4f7m0dqRFfhr0RfdfWSWo="
   },
-  "io/micrometer#micrometer-bom/1.15.3": {
-   "pom": "sha256-nKOxjc3L4T5dZjipTfI7WenVWUflND/gA6sXRtSB7t4="
+  "io/micrometer#micrometer-bom/1.15.7": {
+   "pom": "sha256-rAdvJ7e7GqeMTZ8+qcp2L/SJ7HSDTmHmJ2F5SH+bd/0="
   },
-  "io/micrometer#micrometer-bom/1.15.4": {
-   "pom": "sha256-ABXmHVoKghYxOXm5vgsduiajk+VAqVnsl0qMisYCvxs="
+  "io/micrometer#micrometer-commons/1.15.7": {
+   "jar": "sha256-v4EYs/3EmIVWeb8B30y98rePyO9WG5+v9kjEzrKiQXk=",
+   "pom": "sha256-zqaiMLgcn1M2PquElYqNyLLkR/5PUASL18iYy4mTBYg="
   },
-  "io/micrometer#micrometer-commons/1.15.4": {
-   "jar": "sha256-2ZcSc5V9fNaViHy8aAdyt1hEv88/pwFxiRcWg3mLkYE=",
-   "pom": "sha256-gjxzp3dhh+mUt8YRvmWQiyZlmkEnpdmJg3Ij/1+kMSo="
+  "io/micrometer#micrometer-core/1.15.7": {
+   "jar": "sha256-KVrECXU2NDNMpIi2GCs5gHebolBjyEA5SyM12dwZeTQ=",
+   "pom": "sha256-hVhup7p7x2HADeP+8sLU+3NaC8Yp5dW/b46VHvNBYcY="
   },
-  "io/micrometer#micrometer-core/1.15.4": {
-   "jar": "sha256-MXi4oMCxIKwfSsjgztl+XHOXpqObXiny39ba9mJjgsw=",
-   "pom": "sha256-Ysmyrm4zxjBD1m8+inzfsmvyyIoC5a0Nol/nxCE5zTM="
+  "io/micrometer#micrometer-core/1.16.2": {
+   "jar": "sha256-Q0U8QSyvJbMYAm33PTg0K2Y5NRYT/eWnPrJuVbvLo4w=",
+   "pom": "sha256-XVnwnitiRJDt87FOu30RfSh3eAUPgtALQx3/+2EBzNw="
   },
-  "io/micrometer#micrometer-jakarta9/1.15.4": {
-   "jar": "sha256-yaP7sjB7F53QKJx15qDo4lFQ6HCZDkHASHDH99CjqOk=",
-   "pom": "sha256-ZgGHs7x5vCdLPA6n09KCf8Ng9XWXFLuBAc+3RIi8DlM="
+  "io/micrometer#micrometer-jakarta9/1.15.7": {
+   "jar": "sha256-HalIp9DiTdDbqwyrdrmgDtW2z/2/XoY7dmChsKdMYhw=",
+   "pom": "sha256-Yfhc0G87SbOGIxVhuvEZ1XNEusbO4Sgsf44bCvW8RGg="
   },
-  "io/micrometer#micrometer-observation/1.15.4": {
-   "jar": "sha256-SWk6I5rwIZOE/UH2z15IY54JfF2g9ihDPh+be/MSDRs=",
-   "pom": "sha256-F4+w2wAAmBJRu9nwxt+8/vgEN7wvV2mAA7qc3COz4BU="
+  "io/micrometer#micrometer-observation/1.15.7": {
+   "jar": "sha256-bLEHLG0+Qp7t3aB3qhOzbah/iryXXfdbQ6xioNNnSM4=",
+   "pom": "sha256-9T4n0XsBA5EAc5TRZ8YrOm4Z4RBWStqe1nhZ3pSigE4="
   },
-  "io/micrometer#micrometer-registry-prometheus/1.15.4": {
-   "jar": "sha256-ByUckbe6BCdzlByyGAGf2uhmiw1y0WQIDm2zPeCmiAA=",
-   "pom": "sha256-X228LsSoLcjxw9JcVA0UhFB4FsNainoYUHGQdzhuPK0="
+  "io/micrometer#micrometer-registry-prometheus/1.15.7": {
+   "jar": "sha256-smsIkIqvjZFOBjUQ+ruCvof/1DFLyZYlVBF0c3woxGk=",
+   "pom": "sha256-2ks0NFEMDOeBC7FcY+nQy4/vn5kMF+8+Sh8xyuTOYcg="
   },
-  "io/micrometer#micrometer-tracing-bom/1.5.3": {
-   "pom": "sha256-6O2PDqLXvn4l8jhc2qDIOxQjF2wajS+CPt1IDiDavcc="
+  "io/micrometer#micrometer-tracing-bom/1.5.7": {
+   "pom": "sha256-oNNP6foXzjQiNKvgYdbp2tGdfKaDg/RwofnlyaJlQFI="
   },
-  "io/micrometer#micrometer-tracing-bom/1.5.4": {
-   "pom": "sha256-PuwU2f6z4X5tobvmJyTymxoXcbtq3O6FwG8KW6fXGQo="
+  "io/netty#netty-bom/4.1.130.Final": {
+   "pom": "sha256-dqNTovsxFLYpJzr1qWcHRxN2khV8ppCUw43CNxPXCn4="
   },
-  "io/netty#netty-bom/4.1.124.Final": {
-   "pom": "sha256-JjYm03b6G+14HpVMgeDbM9+quHZZ07WhMnoSfL8qYac="
-  },
-  "io/netty#netty-bom/4.1.127.Final": {
-   "pom": "sha256-7Pd2NMh0A9eIJSvf7mY0f5qHPid0dgLWxUqEVnmkm9g="
-  },
-  "io/netty#netty-bom/4.2.0.Final": {
-   "pom": "sha256-+q0GIXkS4qfLmTtFIAp5y9JRyXsEMzuLm5njcK8Vfbk="
+  "io/netty#netty-bom/4.2.7.Final": {
+   "pom": "sha256-TV0qyVtZIFQamzlncTfm7PnpztcPSoG6PtcDXKGwlgQ="
   },
   "io/opentelemetry#opentelemetry-bom-alpha/1.50.0-alpha": {
    "module": "sha256-motyKjX+LhSR/JEgCdMdXZ0XyRe/gYq2eumOKXyfxmg=",
@@ -1206,17 +1249,9 @@
    "module": "sha256-2+z7AbAY8c98jV0i6F2OQ7P2M4z1CtUCUzk830Bxr1g=",
    "pom": "sha256-kBWbjAVIrFa3HxGhlIFuENkhVwfTFSJFmCZJej0mqjo="
   },
-  "io/projectreactor#reactor-bom/2024.0.0": {
-   "module": "sha256-q9+I0toctizFQ+OgBJvN0/40JvOfqIH6/38OEifY1S8=",
-   "pom": "sha256-sPfCTHH0Hlqqku03Pm1SI6HTXuKRMDgNhehmSnhPpRY="
-  },
-  "io/projectreactor#reactor-bom/2024.0.10": {
-   "module": "sha256-eijJZTfVcQ67mgCZsw0NulwpaQf8o1RSo/wessNqBZc=",
-   "pom": "sha256-fuypyG++Ds4ei7yf51U+uCEdwKSd30qE3wak4hxy9lQ="
-  },
-  "io/projectreactor#reactor-bom/2024.0.9": {
-   "module": "sha256-wLZbyjpHhdixpuFh8NsJKhPJIslCX8EKKJCPYcPSv/I=",
-   "pom": "sha256-ibksIU8SbVUQTFujkXRS4nWJQ2+3/Fir0vKVPSiMojQ="
+  "io/projectreactor#reactor-bom/2024.0.13": {
+   "module": "sha256-3su5jsUAgdobwUTWtuj90U9k8Fw5tEbUCAWGKPgHG/U=",
+   "pom": "sha256-meuQ2uPyr4deEQVlOIO9AGB0JCU1CFTo7Rh9Qbe0+Jk="
   },
   "io/prometheus#client_java/1.3.10": {
    "pom": "sha256-YFsiNUvY7QBXYpb2c3+NWRbeGgpW1PeXKjZhVNL2vL4="
@@ -1276,35 +1311,35 @@
   "io/smallrye#smallrye-build-parent/42": {
    "pom": "sha256-FBJFawNFSQ+NC00L5SnQSh1Y0Z1a2FvzHDdAwT+Q1t4="
   },
-  "io/swagger/core/v3#swagger-annotations-jakarta/2.2.36": {
-   "jar": "sha256-jdd1/Sflazsmub71rSqyJahy6XgEe+d9yA/g/mCaZBk=",
-   "pom": "sha256-cyZE7PPYjQWlP9NZuM+J4CCAHJ5LV0o6tzTVtlVIyFo="
+  "io/swagger/core/v3#swagger-annotations-jakarta/2.2.41": {
+   "jar": "sha256-cU30uU6JVqht6alfroXV2evN/Qv52E42NLwWtg4wqU4=",
+   "pom": "sha256-5oMAQom2udRfBVNVPuCwTQi6xj07gUxoeywoFUL4/ms="
   },
-  "io/swagger/core/v3#swagger-annotations-jakarta/2.2.38": {
-   "jar": "sha256-zxWqSrfox0fXs9l5ZgpJMg6lbA3Ii3Ah5IzJCcE7mXs=",
-   "pom": "sha256-ud+S6yEEgJjPORpPgvJ4MVcTZNUpqIGvlm4/40ztRFk="
+  "io/swagger/core/v3#swagger-annotations-jakarta/2.2.42": {
+   "jar": "sha256-fHovDc1gToicpxRxuRWoBVch1yzVuelOkIwEGItYQo4=",
+   "pom": "sha256-qYGmXS4QFSc0Tf8OOeElkpbe4tBPwBbZ75NgqpJW/BY="
   },
-  "io/swagger/core/v3#swagger-core-jakarta/2.2.36": {
-   "jar": "sha256-SwVjPS3HDjmy8HWj8bGrIiDF4OiOjrrRJO8J++Oj7ZU=",
-   "pom": "sha256-2HOfvfoHBi+pTTWKXdQRAmleTznSTM1X+eai1IMpqYw="
+  "io/swagger/core/v3#swagger-core-jakarta/2.2.41": {
+   "jar": "sha256-1TGaBLTextvcNZU2474IC9zzkSgd/O2v/wugjrAubwM=",
+   "pom": "sha256-6pOREpZADrsdLOcm1x263vPGOjMqHhglmLOa09J8/q0="
   },
-  "io/swagger/core/v3#swagger-core-jakarta/2.2.38": {
-   "jar": "sha256-6ZyE9YTQiL8fMu7pgYxANUKey2Y/4axJ/JZ+5SFWTD4=",
-   "pom": "sha256-E3VXkjZIWZ3oOYUD94U6Tcqkx29xHxJSTHJ6BBWVHpI="
+  "io/swagger/core/v3#swagger-core-jakarta/2.2.42": {
+   "jar": "sha256-boWXDj4DBiv5e6xgfpICd4/XuSBqvpJB0zIjmOBk3YU=",
+   "pom": "sha256-4P8UvAID/Snz6zC01E0xPeL7eZtoR2scq0G3BzXbt4M="
   },
-  "io/swagger/core/v3#swagger-models-jakarta/2.2.36": {
-   "jar": "sha256-vPmtxshskIKuxXOYe57QniJUOSpchOW0ly3Vf1ymaZc=",
-   "pom": "sha256-LwKuEM6/PQ3j6q+ws66zAROs4Q8lTeGHHyhUgPw8Lko="
+  "io/swagger/core/v3#swagger-models-jakarta/2.2.41": {
+   "jar": "sha256-KHFEw6/PeYB2nSue5s+8/kKfPLOEcPV4vB/ZxbA96X4=",
+   "pom": "sha256-hEMpObHPJE+28yzqqS2vbAUuYpVgPXTOgEAEbW/5SLA="
   },
-  "io/swagger/core/v3#swagger-models-jakarta/2.2.38": {
-   "jar": "sha256-dZ8Hpd5UayYmZDxiTg8TEEAvoAd4LhUbT1oyBaSkMl4=",
-   "pom": "sha256-kGlH9lU52LBepRPJYsPIMi9A6ugBwjPGWKUV+xbliOg="
+  "io/swagger/core/v3#swagger-models-jakarta/2.2.42": {
+   "jar": "sha256-N1apuLBpqr1tGkG+7AzIsmSn4/Dk85BMz30XZqtwIy4=",
+   "pom": "sha256-UuPTKi0/HS4s2vGT9sr/18jQ5kDSzY+5gVoEASCpKbw="
   },
-  "io/swagger/core/v3#swagger-project-jakarta/2.2.36": {
-   "pom": "sha256-BdmEubWsZiK4YkFR0NHznA1e4M3c3hBK/kfBdVlbOec="
+  "io/swagger/core/v3#swagger-project-jakarta/2.2.41": {
+   "pom": "sha256-AwTpUEa0DAPbAe3LlmBM7wZqzmHmOep4nku3ih7ClDY="
   },
-  "io/swagger/core/v3#swagger-project-jakarta/2.2.38": {
-   "pom": "sha256-LKHDFdg66t8KLTkrs41ZH69BkT5WLm5+zaDZrKnJHfc="
+  "io/swagger/core/v3#swagger-project-jakarta/2.2.42": {
+   "pom": "sha256-xT9s9Makc9fdSXGjM7WONRohP+bBTUQ3vsuXbQB1wnY="
   },
   "io/zipkin/brave#brave-bom/6.1.0": {
    "pom": "sha256-iUcmZppvAAqtW1/P97rsP42c9wAag9D0gFSxLxbhbpM="
@@ -1339,10 +1374,6 @@
    "jar": "sha256-73h9P3E/xv9PAs1LDb7Qj5PYrzQAyQy7Q/tLXAWDcQs=",
    "pom": "sha256-0RTaY7IJPwvZwqllegFs5w/ro3YFCAalxZldiRPffV8="
   },
-  "jakarta/mail#jakarta.mail-api/2.1.4": {
-   "jar": "sha256-/La3QNkiLRewejIzrGLJriAOImMGG8YU8KgF6AzoVf0=",
-   "pom": "sha256-7DEC3AKrkrICGbnJ6qmQl4rud7Q1Gt+OYcd2jQVxWEY="
-  },
   "jakarta/mail#jakarta.mail-api/2.1.5": {
    "jar": "sha256-qkk3U6y3qMRbqPTJzxIwp04gI3BW3Vtci8hsWD6M+g4=",
    "pom": "sha256-8DvLWbt34aAJnIkGPZ0JprtNUNVpl6TV7hv1jjhk70M="
@@ -1384,43 +1415,62 @@
    "jar": "sha256-6P6MHf+Ug4WkYdvIXexUZ8vjUPBl7BoPO/7VO3nnsQI=",
    "pom": "sha256-OC2FVbzLdeOu+epfSndOuByFpSs2SlKdkyah59L0jdo="
   },
-  "jakarta/xml/bind#jakarta.xml.bind-api-parent/4.0.2": {
-   "pom": "sha256-SCzbRtTdL1r33IhMim3nPd/+ba9UnvNqbAd/1uQe7Qg="
+  "jakarta/ws/rs#all/3.1.0": {
+   "pom": "sha256-1P3UF4DgZarNWsCZzQSQFxk3zFEi3CyO8biKh7PJQkw="
+  },
+  "jakarta/ws/rs#jakarta.ws.rs-api/3.1.0": {
+   "jar": "sha256-azs2KLi0rt2g0kwzVDNemFSX2O88UQuPMCjpINW4Zj0=",
+   "pom": "sha256-xpejA+n/wxlj6xwnW793pYOn1IKWWsTxuybckeWV/78="
+  },
+  "jakarta/xml/bind#jakarta.xml.bind-api-parent/4.0.4": {
+   "pom": "sha256-T2Jvmnj4adPssUuUOjXlmas8psJZx1SxDwbfvKXWwGk="
+  },
+  "jakarta/xml/bind#jakarta.xml.bind-api/4.0.4": {
+   "jar": "sha256-xQfKaajG3RG/Sv7sng1BLE+jkz//sKhGgOpXJ+hHISQ=",
+   "pom": "sha256-QKZttv0hwjXWKA7U9ZKXotnVe7jG3uIYIn0t1QBgSNo="
+  },
+  "javax/activation#javax.activation-api/1.2.0": {
+   "jar": "sha256-Q/3vC1ts6zGwQksgi5MMdKtY+sLO63s/b9OuuLXKQ5M=",
+   "pom": "sha256-2ikm88i+iYZDzBCs3sbeCwNRpX+yc1dw+gF3sGrecbk="
+  },
+  "javax/xml/bind#jaxb-api-parent/2.3.1": {
+   "pom": "sha256-zRvqpFYNxN/bgmudgJ5GTbIlJt+1QmS654pv9++wjh8="
   },
-  "jakarta/xml/bind#jakarta.xml.bind-api/4.0.2": {
-   "jar": "sha256-DWvP5Hdj6FBHrPfDmDNtyE/4XrytCny287nT6YEkVAY=",
-   "pom": "sha256-q3Jz4mpUgks7czPUlW5uzSbeE6XrPZDuYwIxk6ktcr4="
+  "javax/xml/bind#jaxb-api-parent/2.4.0-b180830.0359": {
+   "pom": "sha256-ctEy4shY0iMPFdBI8ek6J5xAxOnshLxW+fLz61r0tLg="
+  },
+  "javax/xml/bind#jaxb-api/2.3.1": {
+   "jar": "sha256-iLlVoN9XiAomp0cIvDT3Tcr46/TniEOii1Dq6UVzKwY=",
+   "pom": "sha256-ErIM+SJ3NEXDRFwog8v2cfqYIRHpv5+HUCD5MTs4FLE="
+  },
+  "javax/xml/bind#jaxb-api/2.4.0-b180830.0359": {
+   "jar": "sha256-VrnpcCdTdjAHQ1Fi6niAVe/P78hquSDwMsBBHcVHuDY=",
+   "pom": "sha256-sck/wwHX9f5M3hPRlTKZJR2jfv/8kfUjg1UEw/+HNwc="
   },
   "junit#junit/4.13.2": {
    "jar": "sha256-jklbY0Rp1k+4rPo0laBly6zIoP/1XOHjEAe+TBbcV9M=",
    "pom": "sha256-Vptpd+5GA8llwcRsMFj6bpaSkbAWDraWTdCSzYnq3ZQ="
   },
-  "me/friwi#gluegen-rt/v2.4.0-rc-20210111": {
-   "jar": "sha256-4UwfKiQ4Q0k11th8aBqCtWI9t8R8o84f9M1wIwqxqlE=",
-   "pom": "sha256-6Z7+XtgkagItsy0Q0JZuBzNAW9QZx5CBgwYDe7RRZss="
+  "net/bytebuddy#byte-buddy-agent/1.17.8": {
+   "jar": "sha256-WxcRPmbnfKb4rwf/NnwhbflkqYDw6fEeOxqnkyU6pk8=",
+   "pom": "sha256-A5Q0WdSN91eLyqsrp5Q/c+M4+NVNX27fSfHO9eVxuxU="
   },
-  "me/friwi#jcef-api/jcef-1770317+cef-132.3.1+g144febe+chromium-132.0.6834.83": {
-   "jar": "sha256-51h4/1InqDBfRA1YIbQp0MptO3Ie/yyOidILAB9W6Ew=",
-   "pom": "sha256-VlV/Q4s8D4BrHqbK2kjzkImWfxvZJ/9dRMj0xhVlfVA="
+  "net/bytebuddy#byte-buddy-parent/1.17.8": {
+   "pom": "sha256-/msAvNUGPUa4RK+cKd8u7xFxQshziTChGixfVFUSnhY="
   },
-  "me/friwi#jcefmaven/132.3.1": {
-   "jar": "sha256-6Fe3hk8pnaX9NMcKds7y09I3G4tUQbF1u1VGNRc8+eY=",
-   "pom": "sha256-nGbMtYQ4cUwVVGdvlSqsYRXJxtjfI7UCV9DHOAKA8TI="
+  "net/bytebuddy#byte-buddy/1.17.8": {
+   "jar": "sha256-K13cjB9CNL23y0Uzio4QoT4OPKRz6R1dgh1oESfqi6E=",
+   "pom": "sha256-MyJNP05BTdmRVWIzhR6FUlkzbmbin6i4APyUqekxlbc="
   },
-  "me/friwi#jogl-all/v2.4.0-rc-20210111": {
-   "jar": "sha256-gZ5InHXMoqwyjBwEuTvt5QyzJxY6ipqbToexd80zmLI=",
-   "pom": "sha256-Lp2imccXNFIkVvsUOO+t3OoOabyOwX+mqPfwa3dSEh8="
+  "net/java#jvnet-parent/1": {
+   "pom": "sha256-KBRAgRJo5l2eJms8yJgpfiFOBPCXQNA4bO60qJI9Y78="
   },
-  "net/bytebuddy#byte-buddy-agent/1.17.7": {
-   "jar": "sha256-qbqIfcolKtYbfVFTKU805vO99LJzawQ3PRNhWmlfwP8=",
-   "pom": "sha256-gU7kLWsBF/S40etrHWLBbbTAtZfYOzrY2qV4HrFF19w="
+  "net/java#jvnet-parent/5": {
+   "pom": "sha256-GvaZ+Nndq2f5oNIC+9eRXrA2Klpt/V/8VMr6NGXJywo="
   },
-  "net/bytebuddy#byte-buddy-parent/1.17.7": {
-   "pom": "sha256-ilfiDczgDaccM+8+GdndhY/p0gQsouK8onhxcA1SaYw="
-  },
-  "net/bytebuddy#byte-buddy/1.17.7": {
-   "jar": "sha256-NXXcuKmPr5Q9PBWVxHoWBHxPzoqD67smJi8aL2dUY1c=",
-   "pom": "sha256-7n+6hWnDu1wekeWBL9n0oPMb4n5WjVNU4a39GRGfl7M="
+  "net/java/dev/stax-utils#stax-utils/20070216": {
+   "jar": "sha256-fH/QiSyzNi7S5Dzi92yPGPLX/x03HtdJB3W3No8/7po=",
+   "pom": "sha256-BKPo5xarrKTmj49f+ddxJuTWFR194VfKFalup9JRteQ="
   },
   "net/minidev#accessors-smart/2.5.2": {
    "jar": "sha256-m4p7xDhh1hVsAhFm2UH7fd2+RGPi+l7ogHfksBRSqDY=",
@@ -1430,12 +1480,6 @@
    "jar": "sha256-T73tsBBc7cf3ZrlcKX0uiPtqVg2kjzu6oMxTjqi3v3E=",
    "pom": "sha256-Qhs8AMg8LTCtjiUHG/qMTPRaxHunWLX0NkYUsKuLoPQ="
   },
-  "net/sf/launch4j#launch4j/3.50": {
-   "pom": "sha256-1716EuPm1bR/Ou0p/4g89cTKnie3GWkQZnkzH6N+xy0="
-  },
-  "net/sf/launch4j#launch4j/3.50/workdir-linux64": {
-   "jar": "sha256-/uvoOrT+Q5F+qn3/Jy3uDvP6hUvWgzRDRDDgjjoS8zA="
-  },
   "org/antlr#antlr4-master/4.13.0": {
    "pom": "sha256-IiBv17pJUVLlJvUO/sn8j03QX8tD38+PJk6Dffa2Qk8="
   },
@@ -1458,9 +1502,6 @@
   "org/apache#apache/27": {
    "pom": "sha256-srD8aeIqZQw4kvHDZtdwdvKVdcZzjfTHpwpEhESEzfk="
   },
-  "org/apache#apache/29": {
-   "pom": "sha256-PkkDcXSCC70N9jQgqXclWIY5iVTCoGKR+mH3J6w1s3c="
-  },
   "org/apache#apache/3": {
    "pom": "sha256-OTxQr7S3qm61flN3pVoaBhCxn3W1Ls4BMI2wShGHog4="
   },
@@ -1476,8 +1517,8 @@
   "org/apache#apache/35": {
    "pom": "sha256-6il9zRFBNui46LYwIw1Sp2wvxp9sXbJdZysYVwAHKLg="
   },
-  "org/apache/activemq#activemq-bom/6.1.7": {
-   "pom": "sha256-YnqWon/U8rqaU6ffSHhifVbP9At4mygzVBgMS40quWY="
+  "org/apache/activemq#activemq-bom/6.1.8": {
+   "pom": "sha256-qUF6jlh2GhfWVwzZClBokbUfd03TKZ7IC4Uxr/TlMHw="
   },
   "org/apache/activemq#artemis-bom/2.40.0": {
    "pom": "sha256-FYsprPZ3D9dMshRg2A7bOn9lpEjunmFIS4e6hXXiZBg="
@@ -1485,16 +1526,20 @@
   "org/apache/activemq#artemis-project/2.40.0": {
    "pom": "sha256-scin4wRnlJcGSilVpk14E2QqYE3HfxPngLxIOK09FFU="
   },
-  "org/apache/cassandra#java-driver-bom/4.19.0": {
-   "pom": "sha256-1cf3ANJl5EfeOx0lltBQ4NZ+Klnh3i+6liIJLSnoFwo="
+  "org/apache/cassandra#java-driver-bom/4.19.2": {
+   "pom": "sha256-Fd2aJawP2NxTD46JodjZCUFBAmPInO+uGq6r9zJSS18="
+  },
+  "org/apache/commons#commons-collections4/4.4": {
+   "jar": "sha256-Hfi5QwtcjtFD14FeQD4z71NxskAKrb6b2giDdi4IRtE=",
+   "pom": "sha256-JxvWc4Oa9G5zr/lX4pGNS/lvWsT2xs9NW+k/0fEnHE0="
   },
   "org/apache/commons#commons-collections4/4.5.0": {
    "jar": "sha256-APkyY8JnviAbiuUhtEpxNycbFmiENTQL9inbG6wKWEU=",
    "pom": "sha256-xwD5mOHXpqXArvHUzutrrH0XAt1tbtpzoX1n9dbyRn0="
   },
-  "org/apache/commons#commons-compress/1.27.1": {
-   "jar": "sha256-KT2A9UtTa3QJXc1+o88KKbv8NAJRkoEzJJX0Qg03DRY=",
-   "pom": "sha256-34zBqDh9TOhCNjtyCf3G0135djg5/T/KtVig+D+dhBw="
+  "org/apache/commons#commons-compress/1.28.0": {
+   "jar": "sha256-4VIpRSGEVvNkmjm8Sv1wzkvUZiIVGdun03jyFBpGQso=",
+   "pom": "sha256-Az9MeNYy2ojQ646tl0/BSiZDks6/EqtsaNbOp63wxko="
   },
   "org/apache/commons#commons-csv/1.9.0": {
    "jar": "sha256-xBjWqrTbTx9wmD01XejXwedVx1SCCpIpTaLl9QgQIsw=",
@@ -1504,9 +1549,13 @@
    "jar": "sha256-bucx31yOWil2ocoCO2uzIOqNNTn75kyKHVy3ZRJ8M7Q=",
    "pom": "sha256-NRxuSUDpObHzMN9H9g8Tujg9uB7gCBga9UHzoqbSpWw="
   },
-  "org/apache/commons#commons-lang3/3.19.0": {
-   "jar": "sha256-MnM6tLyQtFtj63JnfYhpYQA/1O0RPgexAo+Yd8sqxzU=",
-   "pom": "sha256-10Y5Bqswgf9CzzUx63k7JA+wyj8cJv1Y/IT7IwMqcrc="
+  "org/apache/commons#commons-lang3/3.20.0": {
+   "jar": "sha256-aeXJ+jXaelGl/SCZ3+VqLY0yzyM+L213DnlhRkQCY/Q=",
+   "pom": "sha256-fKg7JwnB56ngO1ds1BQiGQN5SJqAhm5UL4yLlVQRoqo="
+  },
+  "org/apache/commons#commons-math3/3.6.1": {
+   "jar": "sha256-HlbXsFjSi2Wr0la4RY44hbZ0wdWI+kPNfRy7nH7yswg=",
+   "pom": "sha256-+tcjNup9fdBtoQMUTjdA21CPpLF9nFTXhHc37cJKfmA="
   },
   "org/apache/commons#commons-parent/39": {
    "pom": "sha256-h80n4aAqXD622FBZzphpa7G0TCuLZQ8FZ8ht9g+mHac="
@@ -1514,14 +1563,17 @@
   "org/apache/commons#commons-parent/42": {
    "pom": "sha256-zTE0lMZwtIPsJWlyrxaYszDlmPgHACNU63ZUefYEsJw="
   },
+  "org/apache/commons#commons-parent/48": {
+   "pom": "sha256-Hh996TcKe3kB8Sjx2s0UIr504/R/lViw954EwGN8oLQ="
+  },
   "org/apache/commons#commons-parent/52": {
    "pom": "sha256-ddvo806Y5MP/QtquSi+etMvNO18QR9VEYKzpBtu0UC4="
   },
   "org/apache/commons#commons-parent/54": {
    "pom": "sha256-AA2Bh5UrIjcC/eKW33mVY/Nd6CznKttOe/FXNCN4++M="
   },
-  "org/apache/commons#commons-parent/72": {
-   "pom": "sha256-Q0Xev8dnsa6saKvdcvxn0YtSHUs5A3KhG2P/DFhrIyA="
+  "org/apache/commons#commons-parent/64": {
+   "pom": "sha256-bxljiZToNXtO1zRpb5kgV++q+hI1ZzmYEzKZeY4szds="
   },
   "org/apache/commons#commons-parent/73": {
    "pom": "sha256-TtRFYLB/hEhHnf0eg6Qiuk6D5gs25RsocaxQKm1cG+o="
@@ -1538,8 +1590,11 @@
   "org/apache/commons#commons-parent/85": {
    "pom": "sha256-0Yn/LAAn6Wu2XTHm8iftKvlmFps2rx6XPdW6CJJtx7U="
   },
-  "org/apache/commons#commons-parent/88": {
-   "pom": "sha256-i/cmFQ0dakO6CqkgYOVSkzyvKHOqGTlS2dSWRw+p+9g="
+  "org/apache/commons#commons-parent/91": {
+   "pom": "sha256-0vi2/UgAtqrxIPWjgibV+dX8bbg3r5ni+bMwZ4aLmHI="
+  },
+  "org/apache/commons#commons-parent/92": {
+   "pom": "sha256-lPbAJ7FfZAKZXdGyx+o1v+HryItoMrMTQ2i0GZhyGVM="
   },
   "org/apache/commons#commons-text/1.10.0": {
    "jar": "sha256-dwzZA/p7YE0ffve6F/hBCGZylLK0eL6O0a87/7SuABg=",
@@ -1553,9 +1608,9 @@
    "module": "sha256-Ul0/SGvArfFvN+YAL9RlqygCpb2l9MZWf778copo5mY=",
    "pom": "sha256-Hh9rQiKue/1jMgA+33AgGDWZDb1GEGsWzduopT4832U="
   },
-  "org/apache/groovy#groovy-bom/4.0.28": {
-   "module": "sha256-gw04aMOee7MP9lNeilum3ufZuBujtEuq8Q8VBqcgdFo=",
-   "pom": "sha256-8wUszlm1mdU2nk/B2fsun6OVqo53K+3C3NeQfNGKPQY="
+  "org/apache/groovy#groovy-bom/4.0.29": {
+   "module": "sha256-I5KFPCD/O3R0eR1m+DGQnyU5bLOXz2O/FeGZilwLgvw=",
+   "pom": "sha256-wkJ33sk/FGvNol9a5DkdZSfjhOITLvoyGEwehStCvKk="
   },
   "org/apache/httpcomponents#httpclient/4.5.14": {
    "jar": "sha256-yLx+HFGm1M5y9A0uu6vxxLaL/nbnMhBLBDgbSTR46dY=",
@@ -1574,6 +1629,10 @@
    "jar": "sha256-bJs90UKgncRo4jrTmq1vdaDyuFElEERp8CblKkdORk8=",
    "pom": "sha256-PLrYSbNdrP5s7DGtraLGI8AmwyYRQbDSbux+OZxs1/o="
   },
+  "org/apache/httpcomponents#httpmime/4.5.14": {
+   "jar": "sha256-1AEkPVxurpKKNxIbboGRWMjDLqBYR5PnKFu0iasqPRc=",
+   "pom": "sha256-4P7ErX/5JZwC3objM3YcmgPfmgW2Rjl+OjJdHDT4/rE="
+  },
   "org/apache/logging#logging-parent/11.3.0": {
    "pom": "sha256-pcmFtW/hxYQzOTtQkabznlufeFGN2PySE0aQWZtk19A="
   },
@@ -1594,35 +1653,55 @@
   "org/apache/logging/log4j#log4j/2.24.3": {
    "pom": "sha256-wUG0hj/AzqtYOJShPh+eUsAfwtdYcn1nR/a5nVBA87E="
   },
-  "org/apache/pdfbox#fontbox/3.0.5": {
-   "jar": "sha256-6KYr4t8noNRBkbZmnAsY327+UnEjLbjcuHRdXZd0dVs=",
-   "pom": "sha256-I/bas9ldDvUDM8n3ZZp0ChCwYZ3eEXbqYtyLSTU4jr4="
+  "org/apache/pdfbox#fontbox/3.0.6": {
+   "jar": "sha256-egn8sMYw5HGsJrNHykWg2K71qWnMWa6/8cV/6SKT4rE=",
+   "pom": "sha256-RP18HBKL1r/1Kj9kvHiIcQD6zS5J8rJoGGMHfGdoFa4="
   },
   "org/apache/pdfbox#jbig2-imageio/3.0.4": {
    "jar": "sha256-KcspUWIvEKz2H9BlbE5vpVYhlKkJX3odJqpCbi9rF+s=",
    "pom": "sha256-KOp8SskuCYX3lqi8aJCnvviSZwetrf0eLIVsmwvho4s="
   },
-  "org/apache/pdfbox#pdfbox-io/3.0.5": {
-   "jar": "sha256-bfPztNtP1V71AoR+pOTrxY4okIgA6G6rAxNF7+IZtwU=",
-   "pom": "sha256-NVvL5DdA/CEouNwRUQsTutOrPcet1Cnjt0q72WA3iVc="
+  "org/apache/pdfbox#pdfbox-io/3.0.6": {
+   "jar": "sha256-GR6sY3Vv8NvIQeOX6Xz6DL39JRWXLWDvVjmgqohKfkc=",
+   "pom": "sha256-EClai3kj970whlODleHVo/XLQ/503tNMsHwy97P0X4U="
+  },
+  "org/apache/pdfbox#pdfbox-parent/3.0.6": {
+   "pom": "sha256-EdzNtSovFEpIui+89npGrcTaN5JZQ/xNkhLfiSMxqN4="
+  },
+  "org/apache/pdfbox#pdfbox/3.0.6": {
+   "jar": "sha256-h7kSK3j1If74PigG2Y5+SD4Enwh+piZ7ctMZ9nIBkQE=",
+   "pom": "sha256-PkOO4NLXVJ0IVPDy5LJnWK699Ocv1JMTSafHLzPI1S8="
+  },
+  "org/apache/pdfbox#preflight/3.0.6": {
+   "jar": "sha256-QHhfcBZrmnp4BXmQuGNMsVE/aHGt5YU+TCKmLi9IAOM=",
+   "pom": "sha256-NuCmVj9a2QMB1pGtLQ9Qu112/lKvURX8rD0rudNppoo="
+  },
+  "org/apache/pdfbox#xmpbox/3.0.6": {
+   "jar": "sha256-ATRBZTxgKBTu5Bo82DBeBlCHQN5/u/dRxTR/o8TSJ/g=",
+   "pom": "sha256-LwFS3KrhAotX9y88wYUreM/4KNMNEtwefwuh4cGi9XY="
   },
-  "org/apache/pdfbox#pdfbox-parent/3.0.5": {
-   "pom": "sha256-HKnfIMk56uhgJQonn+oCoRzdK0DkJa2Q0M5Ma3d8gpY="
+  "org/apache/poi#poi-ooxml-lite/5.5.1": {
+   "jar": "sha256-5uN63rbW7otA7Eka2VXZNNj5mCerBQ8QWxgoblmx2ec=",
+   "pom": "sha256-AsTEOpetgyzwPFQr3l4icb2asR5c1R2E2zzBDVAbxNQ="
   },
-  "org/apache/pdfbox#pdfbox/3.0.5": {
-   "jar": "sha256-8OXToeVzxwfk+8wu6OQuqModUmG9yzoFoI0hGFU8Hlo=",
-   "pom": "sha256-oFmNxJdGm9W/HEjFubAmcqJlaQG435sfG6pJy3huZYM="
+  "org/apache/poi#poi-ooxml/5.5.1": {
+   "jar": "sha256-vXvi/f4/0sFoT6gTNRwnmP1ja0T2I24GdFANT4/xwvk=",
+   "pom": "sha256-dgJ7I5W96CPm1Tn24ChLdi1gwqjycSzHiLpN1I9WN2w="
   },
-  "org/apache/pdfbox#preflight/3.0.5": {
-   "jar": "sha256-VbjnOQq1pEH+KHsXwB1m/dyHzo9aLyB8ALnyR/xgHoo=",
-   "pom": "sha256-CQ41b52f7RJ7CwpC9IVOMxx0lh/p/Za15G58Mds2ozg="
+  "org/apache/poi#poi-scratchpad/5.2.5": {
+   "jar": "sha256-IzsnmDDIxozlezICFk1bzuU4UKdwiDxGdM+4091S/FY=",
+   "pom": "sha256-NV0PVbyNmpWuThAunwuAXus9gM2J3FI67x4KSduNLQc="
   },
-  "org/apache/pdfbox#xmpbox/3.0.5": {
-   "jar": "sha256-AXiZsvtcKvcU0wxSzKks3o8SmZq/MUDU8NXxEzT2L90=",
-   "pom": "sha256-E6MTEo+lkzyjcj8gwYKO5oJUHRRqX7BK5JtXoqYFC4s="
+  "org/apache/poi#poi/5.2.5": {
+   "jar": "sha256-NS4bRKV3evLfPX3ECM2p91+TLQ4BJfoafTNqE8CmY6c=",
+   "pom": "sha256-is53MUQVqafiVF77HvZJHJ++E+qzhXltsBYvRWy6vx8="
   },
-  "org/apache/pulsar#pulsar-bom/4.0.6": {
-   "pom": "sha256-emqGOP+IF8nMt9k6xMRG8Z3g8ivHV0xht/BJbB9xmjo="
+  "org/apache/poi#poi/5.5.1": {
+   "jar": "sha256-bFLodsp1d1oRtW5LNqdUH2goJ/VkBnJfzYdWC3ku49g=",
+   "pom": "sha256-ndI0iKPuzSzAg3p16elrvf7OhZHOEyKlalO3yZcoMmM="
+  },
+  "org/apache/pulsar#pulsar-bom/4.0.8": {
+   "pom": "sha256-2SSnJ7WA5fkFmObuccivDd5jvBA4Xhl2bfqGlhDkk0g="
   },
   "org/apache/pulsar#pulsar-client-reactive-bom/0.6.0": {
    "module": "sha256-PZSBOoS8//FI814RaYfo8w/MUAITTrMvVDDpa03AX/k=",
@@ -1632,15 +1711,15 @@
    "jar": "sha256-VRPnQX7cHrcYitxN4DEukxVr18ptbB5gctPgAG3v/yM=",
    "pom": "sha256-Ez/s/gIYho799ZY03YaS9/Ke5uLeQynWdwDJF6OE7kA="
   },
-  "org/apache/tomcat/embed#tomcat-embed-core/10.1.46": {
-   "pom": "sha256-TZWq8O6Un51Sj9kAw55Jvin4q3BCJx45RAARrBtrUy8="
+  "org/apache/tomcat/embed#tomcat-embed-core/10.1.50": {
+   "pom": "sha256-f9P145k1PJUOnzE376vA3W1pmnkrC4AzVXmzxvrLi6U="
   },
-  "org/apache/tomcat/embed#tomcat-embed-el/10.1.46": {
-   "jar": "sha256-XGkkfQmE61+EdWwGfCJXXY9K//ByE+HYErxTVNG0gXM=",
-   "pom": "sha256-G/a7aCORuIOVFQqQmVz9KzW9Zt/SDF1+8g83OD8UNbk="
+  "org/apache/tomcat/embed#tomcat-embed-el/10.1.50": {
+   "jar": "sha256-XxHVvakRSVu1GaM5wjdgmg2jm/NPDoe+CiVJfSKn8FY=",
+   "pom": "sha256-yheW5tl/eGAshbwE9EMulRt4DPXjbGKYYgTDK4wTdRI="
   },
-  "org/apache/tomcat/embed#tomcat-embed-websocket/10.1.46": {
-   "pom": "sha256-pYfr0CRP5HfaxJ0o+vw5q8YyBGCKSKBYwk0QA9AH/Uc="
+  "org/apache/tomcat/embed#tomcat-embed-websocket/10.1.50": {
+   "pom": "sha256-pu6nBaLtKnrpPO+3g00hCcWi+VllP0MYWo3K9UGFNgE="
   },
   "org/apache/velocity#velocity-engine-core/2.3": {
    "jar": "sha256-sIbO6P2Bg+JAtK/PVP447DPdjrDaQUY25b96pNmFZik=",
@@ -1652,6 +1731,10 @@
   "org/apache/velocity#velocity-master/4": {
    "pom": "sha256-eirHPJDdEEtaB+bizQPpXsKNKfO4ME891//87LBJcS4="
   },
+  "org/apache/xmlbeans#xmlbeans/5.3.0": {
+   "jar": "sha256-bMado7TTW4PF5HfNTauiBORBCYM+NK8rmoosh4gomRc=",
+   "pom": "sha256-kG0Z2CtlNlFIxGTw3znNwzkeJ5/kYPBZAIukzofJD1c="
+  },
   "org/apache/xmlgraphics#batik-all/1.19": {
    "jar": "sha256-XcMtc9WGsStsSlRbg+tTfl48LNggqHNzCwc7LpTc9SU=",
    "pom": "sha256-xo20Pw5lXMpnatNyaffr2V5zFtyc3vv65PKNkXbGW4s="
@@ -1668,20 +1751,16 @@
    "module": "sha256-4IAoExN1s1fR0oc06aT7QhbahLJAZByz7358fWKCI/w=",
    "pom": "sha256-MjVQgdEJCVw9XTdNWkO09MG3XVSemD71ByPidy5TAqA="
   },
-  "org/aspectj#aspectjweaver/1.9.24": {
-   "jar": "sha256-deQif7fcX5fD1Gic0cJDn02wvRjOovokLEZWzZPFmao=",
-   "pom": "sha256-JExiUSK8NBpYUYRPIvhY0Kl1WYrk3M47h/H9VIF5BkU="
+  "org/aspectj#aspectjweaver/1.9.25.1": {
+   "jar": "sha256-T+hv3Bj66lcfKRKccOqtXRITY1BKBteQe+iPbGC6MRY=",
+   "pom": "sha256-JhAZ0sh9189JyAi0YSTZw9HF6siIbJxhc0th+I/aqk8="
   },
-  "org/assertj#assertj-bom/3.27.4": {
-   "pom": "sha256-AfwfeOavD6DmNLTbD8bNdYQr+5g+mo3SaiTeGvILOcg="
+  "org/assertj#assertj-bom/3.27.6": {
+   "pom": "sha256-Irh92pqrg/odDz6kCbUk56RJIc+PX4eZnPWQRvD+C8M="
   },
-  "org/assertj#assertj-core/3.27.4": {
-   "jar": "sha256-zGmqhPeTVstjXD+f8/ht/w+djufve2hKLJqZgE/0UAg=",
-   "pom": "sha256-nLMcgATISEPShMQCqBRTvupFCb+neP9CKmcvfny/Ygw="
-  },
-  "org/attoparser#attoparser/2.0.7.RELEASE": {
-   "jar": "sha256-dd0cBFSSv/jhljqrsov+kDwgZOEeJ/4vDwr/GtPYRHY=",
-   "pom": "sha256-sJ04k7/zYJkkXdPBnELIDdzLGAukcvlMGqti8A41vgg="
+  "org/assertj#assertj-core/3.27.6": {
+   "jar": "sha256-snhysEmryI4jyFPOWReUXdV9Q70xF12FLjlB0qb9AjE=",
+   "pom": "sha256-sPgJRcedY8PDPWEL2HVNXppUNpVfev1oPQFg2GErquw="
   },
   "org/awaitility#awaitility-parent/4.2.2": {
    "pom": "sha256-X123oZqQMkVHlOJP5gCsfe0UJqKJGdxKwUxK7haMWiU="
@@ -1700,13 +1779,13 @@
    "jar": "sha256-VqBUyxcNQfsfi6CylWiAYli3/+/cXpi3fvltR0Dz1rw=",
    "pom": "sha256-KFuL5ZWHD2HXXniBsPtO3C0ao30KecT8j/Lczx2caf0="
   },
-  "org/bouncycastle#bcpkix-jdk18on/1.82": {
-   "jar": "sha256-vccj4gg0gyrGrxNstbX/BeQ7cdT6FRzGUQ2SEu4IbmM=",
-   "pom": "sha256-9ZxFA6pO73U+GBOvaX5XtEbzNZMCXlUOuudLDz3+kK8="
+  "org/bouncycastle#bcpkix-jdk18on/1.83": {
+   "jar": "sha256-08TGtwDHTvgWS7FeVJ2TlyG48U/A/4n+GbIgJDvPy9g=",
+   "pom": "sha256-AmbklH6pJ2AXKslf4UwuEzRJlT9Sa1smO/ql4i0MDe0="
   },
-  "org/bouncycastle#bcprov-jdk18on/1.82": {
-   "jar": "sha256-FM3i/fqoiQSAqOW2es7vDJD5ZoLB4jwTO6/cngsyVc4=",
-   "pom": "sha256-IIFtWAs+mNGQCnGsqBnsns7HimpKN+ejwMbCeTkDlD8="
+  "org/bouncycastle#bcprov-jdk18on/1.83": {
+   "jar": "sha256-gs86Kvdmw7yHT202ufIKi5mo8Jdi3HduiiJ6Rdjaqvs=",
+   "pom": "sha256-yHzwb1qsRlY4Dx1EGyRZ++Bm7IErKUab0LP8uLsgV0o="
   },
   "org/bouncycastle#bcutil-jdk15on/1.69": {
    "pom": "sha256-p2e8fzQtGTKJfso8i6zHAEygOAv6dSnyOpc0VJZcffw="
@@ -1715,25 +1794,25 @@
    "jar": "sha256-RTd/22VgqXHupyX1B9kf1rj70Hl9Yb/Ibyy2U8WBhqQ=",
    "pom": "sha256-VwEEzKwN+inkb7ZAL35qchcCwlXe9DvjAcassYwl520="
   },
-  "org/bouncycastle#bcutil-jdk18on/1.82": {
-   "jar": "sha256-RCBpGVitHAuidabW2KYxetvb3JJ3BVtqcqqJyIzajH0=",
-   "pom": "sha256-pel6j6ALh5IPPwsFA7ri1GGx4mEsVviGirV554QqHEI="
+  "org/bouncycastle#bcutil-jdk18on/1.83": {
+   "jar": "sha256-7n0OtOdN5wpzX3+za2BN1catNXINULkUYE2wQhFKAYU=",
+   "pom": "sha256-NQafSI8HXgWdVe3jqKgsi+FmOWqR2T56Fve4XT9ESiI="
   },
   "org/checkerframework#checker-qual/3.12.0": {
    "jar": "sha256-/xB4WsKjV+xd6cKTy5gqLLtgXAMJ6kzBy5ubxtvn88s=",
    "module": "sha256-0EeUnBuBCRwsORN3H6wvMqL6VJuj1dVIzIwLbfpJN3c=",
    "pom": "sha256-d1t6425iggs7htwao5rzfArEuF/0j3/khakionkPRrk="
   },
-  "org/checkerframework#checker-qual/3.49.3": {
-   "jar": "sha256-Nn7b8v6fYGwf21qLpuHJwnYlmT4f+VTjho3nC8xkFrc=",
-   "module": "sha256-dv9CWNsfoaC8bOeur0coPfEGD9Q3oJvm7zxcMmnqWtM=",
-   "pom": "sha256-i+QBdkYoXZFCx/sibPuARFwXfcfBNjsj2UH6bJuwXc8="
-  },
   "org/checkerframework#checker-qual/3.49.5": {
    "jar": "sha256-UIyDxiw0T29+4o9HuIqHl9YRbQQ7/RygV2yCjdHfKIA=",
    "module": "sha256-+zeot4Ic/rPYxSoh7WCqZwPgx0MnW5SWbvLNh6Jnibo=",
    "pom": "sha256-V+9aHvxp0UcORdDRIwiAtt718X3MVVl+xD43REwUkmI="
   },
+  "org/checkerframework#checker-qual/3.52.0": {
+   "jar": "sha256-C1uxpL3E5LEhdIL+WY78qrTh+6ezf5QSY5F4/IEW/AU=",
+   "module": "sha256-jf8ytk0eoRGkV9QR4CxKvHJGH9q6rIzll2bb1+fSpsg=",
+   "pom": "sha256-CWX2sKmMP6+NvCpu9x2GAWyeJKGQVwp3Gb2kq2CHkmU="
+  },
   "org/commonmark#commonmark-ext-gfm-tables/0.27.0": {
    "jar": "sha256-xp0al9H9ycIvnE2QOv9CzC4DeuuhHbpEzHzH8MGR+hw=",
    "pom": "sha256-PXTgI6DbfE2yIhnx6aqcsXPxp+D5ep1FzQ343UK5QIg="
@@ -1749,30 +1828,26 @@
    "jar": "sha256-xgDRrmG1sP8TkeAOtvs5AgHkYSw6ry3BuUBQyHhIQL4=",
    "pom": "sha256-RnLsWVmf6Yu0Gr0VJtn1KJcmr/sj/XCeNru8umM056E="
   },
-  "org/eclipse/angus#all/2.0.4": {
-   "pom": "sha256-/M1yMQnFQB6VNOZYBCnxNj/1yEa0sWkThqbx9zdcoQw="
-  },
   "org/eclipse/angus#all/2.0.5": {
    "pom": "sha256-Yk3ST3oU8IDdCEbK5mINoRb+JUv+snBK0uDxldqNbag="
   },
-  "org/eclipse/angus#angus-activation-project/2.0.2": {
-   "pom": "sha256-r5GIoQy4qk61/+bTkfHuIVnx6kp/2JDuaYYj5vN52PY="
-  },
-  "org/eclipse/angus#angus-activation/2.0.2": {
-   "jar": "sha256-bdO8/8IrzoOwc3ag4uCU5JZKMZXUEY+0PjgO81Q2zB4=",
-   "pom": "sha256-deViGn3IWMmW7nDGtNiE2QHRh4Ns5sZxIMr5VH5vxXE="
+  "org/eclipse/angus#angus-activation-project/2.0.3": {
+   "pom": "sha256-00lnOGg3iZZGKSpFGj7PHk79EmLCkbN9FeENPZDsK80="
   },
-  "org/eclipse/angus#angus-mail/2.0.4": {
-   "jar": "sha256-hzAYZVhLrZFwZis+7vA1Cqr+pFIkg+OOVK6H3D3z6Vg=",
-   "pom": "sha256-hQ9aU/bgvIyFxRwmuDzkvVGEsbmC3zTRMfYIRO2T6zg="
+  "org/eclipse/angus#angus-activation/2.0.3": {
+   "jar": "sha256-pr01xTjPkP/5Qa1iWMQMCPygtcnD9TbGVxFPJ84FJ6c=",
+   "pom": "sha256-NcnhYgmychJhNU6K6pcWJmSK2dQgHSIb2WkB2QA3LaA="
   },
   "org/eclipse/angus#angus-mail/2.0.5": {
    "jar": "sha256-tNjDDTX0Vd72x6Bf5ZWh5i6iuAysPv7B6cz0EYsjFoo=",
    "pom": "sha256-svt2qeqAezVbj/pjTehK3vrC8nnPYNWMtZxqbBFMVa8="
   },
-  "org/eclipse/angus#jakarta.mail/2.0.4": {
-   "jar": "sha256-CO0mFHVJG7thXsuFJ6jorm99UHtuuhhwYaXGMMU7ARQ=",
-   "pom": "sha256-QvSqsW1XyK0CBhj83SZPpysbwYmLxWxzcmbCvObKssE="
+  "org/eclipse/angus#jakarta.mail/2.0.5": {
+   "jar": "sha256-9IABdVpKWRuxtgKWUzf88xbXlMQ3gwUviO3gUTBTk1g=",
+   "pom": "sha256-I9yw6rKsmiVd4SuCzicyRVKbm2N7mDEzB3eAmO9u4WA="
+  },
+  "org/eclipse/ee4j#project/1.0.5": {
+   "pom": "sha256-kWtHlNjYIgpZo/32pk2+eUrrIzleiIuBrjaptaLFkaY="
   },
   "org/eclipse/ee4j#project/1.0.6": {
    "pom": "sha256-Tn2DKdjafc8wd52CQkG+FF8nEIky9aWiTrkHZ3vI1y0="
@@ -1786,158 +1861,248 @@
   "org/eclipse/ee4j#project/1.0.9": {
    "pom": "sha256-glN5k0oc8pJJ80ny0Yra95p7LLLb4jFRiXTh7nCUHBc="
   },
-  "org/eclipse/jetty#jetty-alpn-client/12.0.27": {
-   "jar": "sha256-m8kgTbyi+f6n2AY3AfDveG73/6X0HAtlfplfTFYCDsw=",
-   "pom": "sha256-BCz5blLrc3NuiaES/gvGIV9Jx+i1cACRhiXMejt7YMI="
+  "org/eclipse/jetty#jetty-alpn-client/12.0.31": {
+   "jar": "sha256-YfSKZck8AcL7UTEgZe2mCLcqjScUkYipwc0SLjb4ZL8=",
+   "pom": "sha256-0oRS+Pw332L/Y3noo5zCg9peE1B1kT9Z30qDop86hWg="
+  },
+  "org/eclipse/jetty#jetty-alpn/12.0.31": {
+   "pom": "sha256-x0PYIEHm2GaWdhcJtzV7AhAudD0d/UhO8PC6ioPKtlA="
+  },
+  "org/eclipse/jetty#jetty-bom/12.0.31": {
+   "pom": "sha256-ZhJzCqvK3Y7P09fN6/gB9p+wNHi4Oy7JMtXBCuQ/D0M="
+  },
+  "org/eclipse/jetty#jetty-client/12.0.31": {
+   "jar": "sha256-/ZSOb3x3YFIWHNkUZ8NzMqZG9LrNw//rBJ+YO7U8Yho=",
+   "pom": "sha256-FnzISrQegVGtxy+ZB/8lYQtn8FbtJtkNW3rB6v87g/w="
+  },
+  "org/eclipse/jetty#jetty-core/12.0.31": {
+   "pom": "sha256-pvNvex9wbfosjsDZ84sxOTH1I9iZHPfJv9++H3ffHCg="
+  },
+  "org/eclipse/jetty#jetty-ee/12.0.31": {
+   "jar": "sha256-1V7F5JullP5HS5LV5cIAFjOO1KKvRIDNvbV4Z3ZM/QY=",
+   "pom": "sha256-FMQ9urHRggfftzxykI3R47xcM5qbxIENmZ+ytSPZF7s="
+  },
+  "org/eclipse/jetty#jetty-http/12.0.31": {
+   "jar": "sha256-6sZLCNAPTLnQqiw4DGPUH4fS5nJuB3nK9Paf8ICJEdw=",
+   "pom": "sha256-L9qtNkLAL8BiQ2S9zy32cYJK82b5TUXzkFbnTvEUxJM="
   },
-  "org/eclipse/jetty#jetty-alpn/12.0.27": {
-   "pom": "sha256-iH1O4l5lOFZvZH9XXFuTGvbyBa6pKr63cCYHMIJOEJU="
+  "org/eclipse/jetty#jetty-io/12.0.31": {
+   "jar": "sha256-yuXeQ9quz34Lq8kqYa9dnZHoNNo/jh9QZRniBXKIJ+E=",
+   "pom": "sha256-BZ4XvcjRpesXUOQ69r9ZCy66vCV029Udr5yQRHwCh+U="
   },
-  "org/eclipse/jetty#jetty-bom/12.0.25": {
-   "pom": "sha256-9qh6HNgykiWtLLlspl8xsavzbGXNlDV/FiNvIHyhL8M="
+  "org/eclipse/jetty#jetty-plus/12.0.31": {
+   "jar": "sha256-g9WJeP+UV/2s9Zi8WlZlYsbo/y9nWDrBW2vgfitmhyA=",
+   "pom": "sha256-SFQ1jEzn5mt1z1LkBSL7bW1aSydjzekKpEKVXsfNa+8="
   },
-  "org/eclipse/jetty#jetty-bom/12.0.27": {
-   "pom": "sha256-3YVZ0zTh40PUUND8ZrWCBB4m/kxLe/w9wx2JjRM8Yds="
+  "org/eclipse/jetty#jetty-project/12.0.31": {
+   "pom": "sha256-fZCAKH4UgzaJJ/Y4J41XnLqBbMYEg9gjhFoTDtlSN3c="
   },
-  "org/eclipse/jetty#jetty-client/12.0.27": {
-   "jar": "sha256-+K29ogKTzrQ+DdhI69ktiY3faIDKAGBgihMm+IugkJs=",
-   "pom": "sha256-i7CobH8TE1oqJCvy6ddke84sB2OeHp7Ux+2r3spC2xU="
+  "org/eclipse/jetty#jetty-security/12.0.31": {
+   "jar": "sha256-shNiAC0RhXt/wRsWFBEI/HPEo4fjLM/IshsK98qaEbs=",
+   "pom": "sha256-vZLFYh5IrtbNHBasWkh32p/dHu23r7lZjT4D92iC5LM="
   },
-  "org/eclipse/jetty#jetty-core/12.0.27": {
-   "pom": "sha256-kh1pcRZgFiMi4r3ol91Ix9zl/BqGW35WyH03eWHQ1G0="
+  "org/eclipse/jetty#jetty-server/12.0.31": {
+   "jar": "sha256-KrvplLQE1xQLxDTDZnwG3smdn5rzEaBPe5+rxWNPBQo=",
+   "pom": "sha256-EdQaOsBh+vBzS4opylxwSvAAAk9dUzthUu8mp2E5s7M="
   },
-  "org/eclipse/jetty#jetty-ee/12.0.27": {
-   "jar": "sha256-nakZaspV1kXrw73/nAliG2+I0sJ2MD4xyC3B/kRfFUE=",
-   "pom": "sha256-uu7lQYGMBcj0nRBpf8ijLPrWzWtF4MeeexMJibNuK2E="
+  "org/eclipse/jetty#jetty-session/12.0.31": {
+   "jar": "sha256-vUddp0oMmIvzdGBGFCgVAJpq0FcPb/vInFzzjI+sgww=",
+   "pom": "sha256-cSTuwgs5aZdUYWpbcBs2u3wDrdvHqE1qRyaKs0XVPuo="
   },
-  "org/eclipse/jetty#jetty-http/12.0.27": {
-   "jar": "sha256-mN8TVO966j6zY+acKnJX5VG3h3ovBsHmIY3t7EI16WI=",
-   "pom": "sha256-K+NCFCM5a3r46SASE2FtHy/YBksummqmNv2Y3xgjzW0="
+  "org/eclipse/jetty#jetty-util/12.0.31": {
+   "jar": "sha256-/pRStHmXnqsKRQz7Mng4NJZ6lpMz566//4abqv4DACA=",
+   "pom": "sha256-pHjUSWUdL0Wk3KfSB1aeaqgTuZ9P6HyWkTjbnx7ieBE="
   },
-  "org/eclipse/jetty#jetty-io/12.0.27": {
-   "jar": "sha256-EDYktEr4/dKC+Z1UsJ5sj8FND0GJdE8JsWF5YSUyFS4=",
-   "pom": "sha256-1HsTok/v011wrTojqiSpU3zfryVTETqGwyatV13MR1E="
+  "org/eclipse/jetty#jetty-xml/12.0.31": {
+   "jar": "sha256-A51XRG7KDVnU+OkzOJEIwLiRnY1XcDaOOTHVMJW+fVA=",
+   "pom": "sha256-pfqvdgHtPqaR2e9+52rN1vaSwtD6KnTR0t60z6lGat0="
   },
-  "org/eclipse/jetty#jetty-plus/12.0.27": {
-   "jar": "sha256-+VQQ2+8QEkQ2WIivd58fwlOO7eynvmCCCucB0FRjpk4=",
-   "pom": "sha256-Gc2IbI9zH5HRKu3djwSjIuacwn6XDqMRlPcGNKFxSdQ="
+  "org/eclipse/jetty/ee10#jetty-ee10-annotations/12.0.31": {
+   "jar": "sha256-jByTPazjEbuQv9CPnSw6glrmWwseDb8ss+8sMLdcQug=",
+   "pom": "sha256-1Vdv2eaodzd+0uDZrBtTOSDk0LYpkcbgrVKxGI722ag="
   },
-  "org/eclipse/jetty#jetty-project/12.0.27": {
-   "pom": "sha256-YmI2pyvnlQPAv+QvLCzK70EPROb9IvLraE5T/mCw+es="
+  "org/eclipse/jetty/ee10#jetty-ee10-bom/12.0.31": {
+   "pom": "sha256-pga3dWzXlD6lml5YYiqSmVMYp+eRl/tT+5CeD3/96tA="
   },
-  "org/eclipse/jetty#jetty-security/12.0.27": {
-   "jar": "sha256-Uifsg4566FcymN8QompsO7JBebdEjIR0sfhxDteGX4E=",
-   "pom": "sha256-VJDf1Zx7QzY8qvKoUTxcFZJIcN8ojq1hTMJizBA/Ee4="
+  "org/eclipse/jetty/ee10#jetty-ee10-plus/12.0.31": {
+   "jar": "sha256-PKbp+9lZvt3OZd7n8aUY01bJJTcI3jO+vEaZL7MWfnE=",
+   "pom": "sha256-n+DlWjM13dt+v9VM/2T6f+AofZ/cdvBCl+sqnJNjqU0="
   },
-  "org/eclipse/jetty#jetty-server/12.0.27": {
-   "jar": "sha256-BUAM5aiEh9g2aXnbRATibY46oL8BJpdkT+5plytf5MA=",
-   "pom": "sha256-ZDjC8oix6FEgq0qPkxK82bp7cj1S0Ro/LOx34qFn74I="
+  "org/eclipse/jetty/ee10#jetty-ee10-servlet/12.0.31": {
+   "jar": "sha256-jPqjltWNTB4v5y+SYdArw4b9S620B4+rNYw2wwnMupg=",
+   "pom": "sha256-b2ig3B/b3N7MNTskzL/2LU3hG4RpxpwM7Rp5CWJ4/CM="
   },
-  "org/eclipse/jetty#jetty-session/12.0.27": {
-   "jar": "sha256-htOIuhhc8u8H+eHvWwywvm/5m84kIyoIJYIqG3n0N0w=",
-   "pom": "sha256-wGZmMD096a7SU15oz7XB4+wQpS1OZhFrqa9bRwGz+Nk="
+  "org/eclipse/jetty/ee10#jetty-ee10-servlets/12.0.31": {
+   "jar": "sha256-6kkbutLGrK8qHliBE6TWjd7kR00S0Vq6VUxzHOAwOTg=",
+   "pom": "sha256-yzmnWGjxD7olCxjYk/wYro0vZi51NJ9vUa7Wy6tSmUU="
   },
-  "org/eclipse/jetty#jetty-util/12.0.27": {
-   "jar": "sha256-bjw8cPWGysdlbmyBKyhUo/T1YpxKm9eGYJ8hXd+cSC4=",
-   "pom": "sha256-7Afayh10ZgC2Scm98+SOfBmabTKwVUhAPTQg1VcV/Bk="
+  "org/eclipse/jetty/ee10#jetty-ee10-webapp/12.0.31": {
+   "jar": "sha256-shtxx7veeSfzlJx2sjZOinufzCYogX0Bl94GbWXblxo=",
+   "pom": "sha256-LbY8ReUFVhiCpUDXaVnrv8Hmyd/LogFXo38ZRJr2tjg="
   },
-  "org/eclipse/jetty#jetty-xml/12.0.27": {
-   "jar": "sha256-xzoLmlbq1AWumnJAk0ZGXf0ZTLxMRaMIg3rgfj159lw=",
-   "pom": "sha256-VH7l18obxWpCvJZQ7uTxcatGBj2Kd48saVDu6owG66s="
+  "org/eclipse/jetty/ee10#jetty-ee10/12.0.31": {
+   "pom": "sha256-00MmWKAQs4ZoJrDTU32UK+aw4jEjFrUrsDf8LA4mlYk="
   },
-  "org/eclipse/jetty/ee10#jetty-ee10-annotations/12.0.27": {
-   "jar": "sha256-mtNENHzNCkGU8+QGVn7d1lNfOjWvMGWXODj0YPuPhIQ=",
-   "pom": "sha256-RgSL3Zx+aLlgq6OgZZGFDCfmWDjvo3wNZE2KwMMcrzY="
+  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket-jakarta-client/12.0.31": {
+   "jar": "sha256-njV4wQWo9ZMu6W7gA6CFiXalb350of2wlUrLaslzbW8=",
+   "pom": "sha256-ucwasHFgDi09DynI5V8uiHe3kvVgyJVpLSw7XIlH/Hg="
   },
-  "org/eclipse/jetty/ee10#jetty-ee10-bom/12.0.25": {
-   "pom": "sha256-na76ox1J2KzxmzUsnpXQcmPHJj6AD2pKvrGqZE4w+Gg="
+  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket-jakarta-common/12.0.31": {
+   "jar": "sha256-EPe5UOiRB3iVaQ71UNJCwNhyGQiCexK5INwPd66VxmU=",
+   "pom": "sha256-KgTAv4IDlGoHam0lZFXWRr6Yygz3ZnMCpveryL+uNZ4="
   },
-  "org/eclipse/jetty/ee10#jetty-ee10-bom/12.0.27": {
-   "pom": "sha256-xhgO2bv8Kpanlm94db5S95g5WdQeXeh8iuqGsFy3DG4="
+  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket-jakarta-server/12.0.31": {
+   "jar": "sha256-2mixTddfK0EJznI0+11xvblC2tLfPhA1Qgausw9WYos=",
+   "pom": "sha256-QjogM0XSh9B5t1nPwxRqRMBdRiAYogxP2WE/6MJkqG4="
   },
-  "org/eclipse/jetty/ee10#jetty-ee10-plus/12.0.27": {
-   "jar": "sha256-QKNoATMLgo5uCoq4T7SGOyInxj9S3gQGxtS0Rbm4zuc=",
-   "pom": "sha256-PU50s0HSA6GZ44uc/slyR0Dr7Hz/QXuHfAbouKMMCZU="
+  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket-jetty-server/12.0.31": {
+   "jar": "sha256-Mgevno6yaRbxTBCkiJ/VF4sUKzB7gvlrEujZBGD0qqE=",
+   "pom": "sha256-bZZdQHl+DuP8uEt9kg6B4us6MLTeDyLZwwIW5FYIcmg="
   },
-  "org/eclipse/jetty/ee10#jetty-ee10-servlet/12.0.27": {
-   "jar": "sha256-hl8OB7T02PhiY0NiVBaUf1OFgR8cuV7Qzo/Auwit3Pw=",
-   "pom": "sha256-UwIBO5EHnhQko7JVM2gq+7oEzijYgqijpXaRwkGWdvw="
+  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket-servlet/12.0.31": {
+   "jar": "sha256-SrQKtN+MBl05r6Uwi+ARrha5ynyo+DGRwm38QjU9v+w=",
+   "pom": "sha256-dc6TIV7eJoJhj6f9WQzLk/wqBG+gXXF5qhf/n3kZFYY="
   },
-  "org/eclipse/jetty/ee10#jetty-ee10-servlets/12.0.27": {
-   "jar": "sha256-UVz3xAsoAtFS8wU0Tx9IThtDUsJmHTulIol7Jg3NPfE=",
-   "pom": "sha256-5ZzttN4/1UWwuig+2Kb2IrDep86XkhULLHVgq9opVrA="
+  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket/12.0.31": {
+   "pom": "sha256-uQgKxJuj/w/lrg0TuFNR/45ovOp8m70s4eGajeVINkE="
   },
-  "org/eclipse/jetty/ee10#jetty-ee10-webapp/12.0.27": {
-   "jar": "sha256-aktQbqIGIaRpsUCaY2QO0ioHoKFDvlzsn5KdB6GEQ8c=",
-   "pom": "sha256-J8J15u5TbeYO3K5Nw1c4e4aq28+o95AIC3ob9qUJd4Q="
+  "org/eclipse/jetty/websocket#jetty-websocket-core-client/12.0.31": {
+   "jar": "sha256-fYf5d6m9VMgUdnHuE7kbrNUcChwqV/m6sF7QJ+B+Qjs=",
+   "pom": "sha256-B5W8e426+E3+yXKCImCBqbBnY8Bg6Gp9Ob0RIZVwCPs="
   },
-  "org/eclipse/jetty/ee10#jetty-ee10/12.0.27": {
-   "pom": "sha256-d+1Hu/dEwT/z8UU0VtcuXCsRrZWs6gKSo5P1ZiDSqH8="
+  "org/eclipse/jetty/websocket#jetty-websocket-core-common/12.0.31": {
+   "jar": "sha256-KpbxuGbp73Corme98PcG7cmqdqtATd1UBi8cvvQmilo=",
+   "pom": "sha256-1stWtqO1XoOv/8Ug8MHGWfjyLA7aUiNTJHw/CPVnRmU="
   },
-  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket-jakarta-client/12.0.27": {
-   "jar": "sha256-X8VWbuu8+CfB0I0wDWlxzO4nxKDJego4C3Aw3F/QSno=",
-   "pom": "sha256-HI7/omYr3Dzxih3XBZMMcUbFr4NhvFwDvhL1qlnuJEk="
+  "org/eclipse/jetty/websocket#jetty-websocket-core-server/12.0.31": {
+   "jar": "sha256-J1BjPAHjPJ1+c+JLMnjVi494/Gp6y8N3TN4/3VwwwCw=",
+   "pom": "sha256-K7fxxoRCeLqy/Njzh+fBFUak06p2NMpSs+58iNnks/Y="
   },
-  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket-jakarta-common/12.0.27": {
-   "jar": "sha256-y8CmI5EspFGho9nR/zasAqsdksClF+vhjtMts1fmUQE=",
-   "pom": "sha256-PRYi+64NL+IV+I0DfTcLnY/Fx0EFd6aduK8CbOak7Qs="
+  "org/eclipse/jetty/websocket#jetty-websocket-jetty-api/12.0.31": {
+   "jar": "sha256-QzpIxPUCgXlDPCUriieVPGwjtzZEmf/JTaRkYVvrQJA=",
+   "pom": "sha256-5GVMW3IWA68cuR9J6R5ojzBfKyUmQvSG2/unIvV6iiM="
   },
-  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket-jakarta-server/12.0.27": {
-   "jar": "sha256-QwzPhLxOUCOePHWFDLnabzkHh+IroKnn5dKA2s49YDo=",
-   "pom": "sha256-mx8RYAfAWX33ASB7jChA+YSzferY3imPHNCFtoh+YRI="
+  "org/eclipse/jetty/websocket#jetty-websocket-jetty-common/12.0.31": {
+   "jar": "sha256-o643VkLwT6Vw4LT6gKsqtNd3b/UUTVb2ttrcz9fDv8A=",
+   "pom": "sha256-W00bQfggfXy6/7yR/hyzKrHALR6Sw+VqUvtHrg5bdFA="
   },
-  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket-jetty-server/12.0.27": {
-   "jar": "sha256-iKZaVAqcHI2FNv3kVZazY5ErbkMbBlCD2s0yf25useU=",
-   "pom": "sha256-DbhkDZereyoYZUxeCCBl+oitcZFDfWaDNfqtF22n7sQ="
+  "org/eclipse/jetty/websocket#jetty-websocket/12.0.31": {
+   "pom": "sha256-YhYfooKCDIqzrGQJ2kz3FlKWM4zqi8KZhDu/c1pSC+A="
   },
-  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket-servlet/12.0.27": {
-   "jar": "sha256-9ODjrSyXx/Z3vQ9u6/CWjCq2XrbwU3C6wDsfxAOkvjM=",
-   "pom": "sha256-Nute7QkUbVFW9XSUpl/aTmoHXCqcg/QFk7Xdm+nJX2U="
+  "org/glassfish/grizzly#grizzly-bom/4.0.2": {
+   "pom": "sha256-y6e10IfY7/ejLCI01iZCHLlIMCbaCGuAviofcNO1ZZs="
   },
-  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket/12.0.27": {
-   "pom": "sha256-Ew2+haSSaBbozA4uk1ugMzLorODfxQNGdUWeJaFXcVU="
+  "org/glassfish/grizzly#grizzly-framework/4.0.2": {
+   "jar": "sha256-zBIeeJplzVQu1FGtvWmxvxYyM/8OVfumYwGJb+0wyBY=",
+   "pom": "sha256-6t9D2crgPzQMavmLc9fEerafd+k9OP2W1toEr3MnwoM="
   },
-  "org/eclipse/jetty/websocket#jetty-websocket-core-client/12.0.27": {
-   "jar": "sha256-MoIj03dxgWsIC3r0EwRqV8HeGTxjKQZ+hvccT265Zxw=",
-   "pom": "sha256-o02XNsDx9Ez9RGB4Nyghn24WfUMt5nOj0LVRT8di0Sk="
+  "org/glassfish/grizzly#grizzly-http-server/4.0.2": {
+   "jar": "sha256-tAfmdFsJgfH25wsS9z4He62MWHypOfFWegxmR57Bohw=",
+   "pom": "sha256-5o1kXUXO91e5efhO+z/BMupcwMrGjITyoLu7E2SDfQk="
   },
-  "org/eclipse/jetty/websocket#jetty-websocket-core-common/12.0.27": {
-   "jar": "sha256-5uD8dWgiB25d29601cGZDN8Rf1RCutTIFKFDD7vuk0c=",
-   "pom": "sha256-QhH9SGZmd2GpHRVjGO3BANcOYIzv4xdVQA//9E2QNDk="
+  "org/glassfish/grizzly#grizzly-http/4.0.2": {
+   "jar": "sha256-g77A9sPPZWQr1g+S9pmZyOX5YsMajDGSH5ND3TRRxpE=",
+   "pom": "sha256-ZDbRIggX+t7NiF131QvKMYbewLM0Sco4+dHkAifb/Fk="
   },
-  "org/eclipse/jetty/websocket#jetty-websocket-core-server/12.0.27": {
-   "jar": "sha256-8cjQfvnE+sf31eNVQZgZGvo+fv9yjDWmAvQTTWCvybo=",
-   "pom": "sha256-OJGLMHzOWmrkD1uW73Btzb9roNm3B4BFys2PZkK389A="
+  "org/glassfish/grizzly#grizzly-project/4.0.2": {
+   "pom": "sha256-bG830vIHNtdEKV63WevYhxjr0VuEoT2mFE3gzIyIlhc="
   },
-  "org/eclipse/jetty/websocket#jetty-websocket-jetty-api/12.0.27": {
-   "jar": "sha256-IIMr9Hqhd8lacspkoCDFZYPB4BKYYGhu14G2bNYDDxE=",
-   "pom": "sha256-Tl1ohVPofBetCEUY89drO/bQyboUZWwqc44x26zBE0E="
+  "org/glassfish/hk2#external/3.0.6": {
+   "pom": "sha256-HRyIIn2+K7eMKkSn472dteOqOvcPFKZjI6qBsKXUnpw="
   },
-  "org/eclipse/jetty/websocket#jetty-websocket-jetty-common/12.0.27": {
-   "jar": "sha256-fA9CN1TYbZ+iEwPPcrgnn+QvI8oYz+E2QXq4cwsu5pQ=",
-   "pom": "sha256-7Zc99K1Etv2oSNWqfPqNqEvkX/LzZA4//96lgmgNZt4="
+  "org/glassfish/hk2#hk2-api/3.0.6": {
+   "jar": "sha256-wEmiGp/ZMWx+KRorwog19w0lr/tiPcFZmoO2uE7IOk8=",
+   "pom": "sha256-1qw9qzMZyFheEkaCpXfGLu1yoOZLR8Q+Bugld669aX4="
   },
-  "org/eclipse/jetty/websocket#jetty-websocket/12.0.27": {
-   "pom": "sha256-HZYZbUK1N/fklMn3xFqJxz2Es733XszhZ8L6knkMSzc="
+  "org/glassfish/hk2#hk2-locator/3.0.6": {
+   "jar": "sha256-4mZNIbAXw6oVGLkTJkYCvqYE7cVNNWEDwQr7qZq9BPw=",
+   "pom": "sha256-JxO73h0Aikt6Z2PzNSTH8AccY/qCzAaR5M4yPpicpis="
   },
-  "org/glassfish/jaxb#jaxb-bom/4.0.5": {
-   "pom": "sha256-7JfsQtk308iVGXl+RCRvgN4IUIGax6euZ1xEl7cHXDk="
+  "org/glassfish/hk2#hk2-parent/3.0.6": {
+   "pom": "sha256-AL2rCNWOtMDpdwVCBWS2mzoGNMhYP1jATawyY/O9K2U="
   },
-  "org/glassfish/jaxb#jaxb-core/4.0.5": {
-   "jar": "sha256-rT/ZvwDePtqYWfcLbPsBHi/pkEgE4WomZQkoiOzg/co=",
-   "pom": "sha256-S1OSE3b7/exg46j+8FjMPcmdn8o+nJUOhZKYeYRghXI="
+  "org/glassfish/hk2#hk2-utils/3.0.6": {
+   "jar": "sha256-/ITYWgdEtXbZ7H21hF7rmY7VMqlFDdGcjJIsPuaSYgY=",
+   "pom": "sha256-NUOJtRSguxyTA1F6CWe+GFfaFMB3p5hm9vjSNG0KeEg="
   },
-  "org/glassfish/jaxb#jaxb-runtime/4.0.5": {
-   "jar": "sha256-SF2JQOdjc6fzAIFepVBL9bcmwjRCWtMJcQGdEzEkzKQ=",
-   "pom": "sha256-d8T6BuLZyVN2LC5jUXN3oa4oWbGBssEzdZy1poKojKA="
+  "org/glassfish/hk2#osgi-resource-locator/1.0.3": {
+   "jar": "sha256-qrXXhJ98/Nosx8VBuhvTZRUdQidvFRyCU4ckXf3j3XQ=",
+   "pom": "sha256-i2Yi64HlVymfvZqoVLxax20wf3rl53BYZImli7Uziyo="
   },
-  "org/glassfish/jaxb#txw2/4.0.5": {
-   "jar": "sha256-kXNVvEUUgfMNBDsk0SMRBReWavNDg5AXc4goENykgOU=",
-   "pom": "sha256-a2gzdWAy4YOaQBRoFaWY7IsFg6Lv+9Rd311UMB9Ky6s="
+  "org/glassfish/hk2/external#aopalliance-repackaged/3.0.6": {
+   "jar": "sha256-qCttGjSDJO+I3IB8fNeq9jOYXL/3swA2+2GhuGmB2EA=",
+   "pom": "sha256-+WC9Fv4TmZXL8T1AoEJhbIueGH+CtOXDK6pGr8m5/Nw="
+  },
+  "org/glassfish/jaxb#jaxb-bom/2.3.0.1": {
+   "pom": "sha256-2U9t6/h/JGjDw4KPVI3S84VX9BsSrsBzKSLMXWG+EPE="
+  },
+  "org/glassfish/jaxb#jaxb-bom/2.3.9": {
+   "pom": "sha256-9jCaWUu7NBuuVtF0bTfOiq0fbOIi3bYCxoDHSJmtQ04="
+  },
+  "org/glassfish/jaxb#jaxb-bom/4.0.6": {
+   "pom": "sha256-frfNg7krfC/QqK5mvLNQY1TxZqE/gtKmbB2WJZcy0qU="
+  },
+  "org/glassfish/jaxb#jaxb-core/4.0.6": {
+   "jar": "sha256-670nQge0hg0NxuLUTW29tZRc7eASItLlBmHUX11GwPc=",
+   "pom": "sha256-5QE5dojXYwFJGmZA/I5PmoW+EkwaGc0+9Aa/BXv4ELc="
+  },
+  "org/glassfish/jaxb#jaxb-runtime/4.0.6": {
+   "jar": "sha256-HA1X+MJflgXVovetCodYGJN3ashbALEBsmUSWO2qkRg=",
+   "pom": "sha256-XBFy9Czz+rcUb6M4ITeWxkhD/fMipZPiRT3M8pgGYTE="
+  },
+  "org/glassfish/jaxb#txw2/4.0.6": {
+   "jar": "sha256-/MdJeFQS7zgG/eHOcPk+9aAGXcxH/kSbyHHbB5XLEa8=",
+   "pom": "sha256-avFKkbP56eMX96WOgNy+/T308vIFRINZ/zocWQFic3Q="
+  },
+  "org/glassfish/jersey#jersey-bom/2.41": {
+   "pom": "sha256-MZBsZuDom596ThJ6En17IkPoQAyUsxBtM+BHKNgOYUU="
   },
   "org/glassfish/jersey#jersey-bom/3.1.11": {
    "pom": "sha256-3DdcE5WY+5VgZlWat70vwxGHlvVcMMT19LW8O0dEIrQ="
   },
+  "org/glassfish/jersey#project/3.1.11": {
+   "pom": "sha256-0sAaDDv9lcCHl+FhePUlAWzPEudYUo6uG901UXrVDfs="
+  },
+  "org/glassfish/jersey/containers#jersey-container-grizzly2-http/3.1.11": {
+   "jar": "sha256-/zn2epqi6OHHtZUkxt2Xc/YHocMHVpwmh8Hkg4WhUY4=",
+   "pom": "sha256-GzqUkEc3Xl7M4fmTVVjrj86h6d12TrsrJpA3myk0pfk="
+  },
+  "org/glassfish/jersey/containers#project/3.1.11": {
+   "pom": "sha256-ZJwIEcmQf12y85FoimBT7AGS8F5oMiD8mII2CYgz5BQ="
+  },
+  "org/glassfish/jersey/core#jersey-client/3.1.11": {
+   "jar": "sha256-nw9TKmurtTD0x9b8T0UrmWqXqnw0JIvySe6oos5jl1g=",
+   "pom": "sha256-l065XrwW5iL+YL9j3SIbCWaaO9NqAEXTdtLDIv3i4XM="
+  },
+  "org/glassfish/jersey/core#jersey-common/3.1.11": {
+   "jar": "sha256-7FFtfC/c/NfrdznqzzzWkU4XoVlf1FgmszyHZZZZgbI=",
+   "pom": "sha256-/shJQsC+skBPjbOWRrqMMPqM/elJPYO7FGUKl/kbDYk="
+  },
+  "org/glassfish/jersey/core#jersey-server/3.1.11": {
+   "jar": "sha256-fd4q32YA8+j3I+N6jJbDGDimgvjbhU/c/PTwBpXW+QM=",
+   "pom": "sha256-y+VJe4ExCM0BGlMEa0T5akNQ5ozlz0T+eiG32RxOzu4="
+  },
+  "org/glassfish/jersey/ext#jersey-entity-filtering/3.1.11": {
+   "jar": "sha256-fHW8gwED1qrtCPgPDzhwHJgQQ/T8y86TeX5jtGwD8/E=",
+   "pom": "sha256-1gGDtWjCo3qYdEla0E1epVv+CynRcxeCYMcvLmybgus="
+  },
+  "org/glassfish/jersey/ext#project/3.1.11": {
+   "pom": "sha256-a7BG1/f6ormVHwBMLvWxSYi86iXu9oDxbWfpbSlrbDw="
+  },
+  "org/glassfish/jersey/inject#jersey-hk2/3.1.11": {
+   "jar": "sha256-+u7phdcLgiOp6yK6q/V52fhgFBcW78r3SwolKmOVn8M=",
+   "pom": "sha256-667WoeVDo3q08uqt1wqEz3P24YffKd2nZaQS5vMEY2M="
+  },
+  "org/glassfish/jersey/inject#project/3.1.11": {
+   "pom": "sha256-2HawxNlN/CHWyem7mcxXmNmwT7MF/KPKIVXfn8A4Obg="
+  },
+  "org/glassfish/jersey/media#jersey-media-json-jackson/3.1.11": {
+   "jar": "sha256-27AhLDyk6Pn/RkC+N4JcZhfqF2va0sIvPU4TuhPMOx0=",
+   "pom": "sha256-gc0/HiYbVcIYeHKcn8gn1PP4MCiI9i5TYqegkY/M/cA="
+  },
+  "org/glassfish/jersey/media#project/3.1.11": {
+   "pom": "sha256-tQmzXrfR7wVA43bK+DvPUC949pI6yrNn7oXX0S6OM3w="
+  },
   "org/hamcrest#hamcrest-core/3.0": {
    "jar": "sha256-t4o6gWkvQhzAH8F97ZpF6ftvOUnHEvjsTQHaa4wGvG4=",
    "module": "sha256-gweKVn1bT3j27cznGvQfDnRjmIELze3N/QLiRVe8mmA=",
@@ -1957,9 +2122,9 @@
    "module": "sha256-sapyAvw/Z9IgZpA9Ph63BS7hD0cyKhy5JfovRJ8lruM=",
    "pom": "sha256-ZvbmB7MHQOORmJglpa4HamyHepm3jrBUqBRmUKr/cus="
   },
-  "org/hibernate/orm#hibernate-core/6.6.29.Final": {
-   "jar": "sha256-p2kzTtG0d6/H88HsTzaNHc2fZTWrJyqFYAN+TxY6Ch8=",
-   "pom": "sha256-fSXGZtnwtzawAfZHd790nEUROnB3dL7W+QOmcHU1qKY="
+  "org/hibernate/orm#hibernate-core/6.6.39.Final": {
+   "jar": "sha256-j0wYxRs+/SuEipYtxRSuzVvH5JkFlmAlzy40GGi0deo=",
+   "pom": "sha256-JMa2Mbx8jDAYOlFj3Reiec36RBlEaJOcnhkTml+/LqU="
   },
   "org/hibernate/search#hibernate-search-bom/7.2.4.Final": {
    "pom": "sha256-FeQ040Zi1w3XLUNQwSGZTHISigSVOyfFOU91y0lV1II="
@@ -1968,21 +2133,9 @@
    "jar": "sha256-KtJGcP0I4h0/Q9MQXVMmvV72sB6BnFzRA4I4ZrlUUX4=",
    "pom": "sha256-uPb9AfPIYdY6VanLcmyxd2kXqjfFj+33rKLtaS9Pc50="
   },
-  "org/infinispan#infinispan-bom/15.2.4.Final": {
-   "pom": "sha256-44lgdyrM1Qk6h4Pqs1UbaXZ5C3ohFW4ioNpZbVYLptI="
-  },
-  "org/infinispan#infinispan-bom/15.2.5.Final": {
-   "pom": "sha256-pYWE4Uusd4EG4YI0XIZlGsRbLRqQFxTRwaztgc7crKA="
-  },
   "org/infinispan#infinispan-bom/15.2.6.Final": {
    "pom": "sha256-u5OCufYvaxwsp5SsAO/N9r9Jgimo1jJg/li5dezIuG4="
   },
-  "org/infinispan#infinispan-build-configuration-parent/15.2.4.Final": {
-   "pom": "sha256-6ev57jNm+l4N4HD7x4iMjHvukRbdPZ7niUgfXTL3lFM="
-  },
-  "org/infinispan#infinispan-build-configuration-parent/15.2.5.Final": {
-   "pom": "sha256-qCfDuEIoLhZAiXFWulWmDwrDOz+Z0FkNLFpCx64Tn88="
-  },
   "org/infinispan#infinispan-build-configuration-parent/15.2.6.Final": {
    "pom": "sha256-Om9mkHTwu24ztx17FOLxh3jFB0X2QNcCfQOA1smMSQs="
   },
@@ -2005,6 +2158,10 @@
    "jar": "sha256-gTMoCgqkQ1i+nRNrUjcDQvRVzLlEquB0OCIKd2YleKI=",
    "pom": "sha256-EBBlOpAAx+qoVqJx+E0HH/Rt6nojdbhKitmiOz5lPOg="
   },
+  "org/javassist#javassist/3.30.2-GA": {
+   "jar": "sha256-66NykJlLXkho86+Y/xE/YkSmsJk4XZrUaIEwfTywGq8=",
+   "pom": "sha256-QieFHLcOQ/c6zti//mkt465EEsSmLc3/BV5RPuPYAaM="
+  },
   "org/jboss#jboss-parent/42": {
    "pom": "sha256-5BJ27+NQkFTLpBl7PWNgxR3Ve8ZA3eSM832vqkWgnDs="
   },
@@ -2048,6 +2205,14 @@
    "module": "sha256-0wfKd6VOGKwe8artTlu+AUvS9J8p4dL4E+R8J4KDGVs=",
    "pom": "sha256-zauSmjuVIR9D0gkMXi0N/oRllg43i8MrNYQdqzJEM6Y="
   },
+  "org/junit#junit-bom/5.10.0": {
+   "module": "sha256-6z7mEnYIAQaUqJgFbnQH0RcpYAOrpfXbgB30MLmIf88=",
+   "pom": "sha256-4AbdiJT5/Ht1/DK7Ev5e2L5lZn1bRU+Z4uC4xbuNMLM="
+  },
+  "org/junit#junit-bom/5.10.2": {
+   "module": "sha256-3iOxFLPkEZqP5usXvtWjhSgWaYus5nBxV51tkn67CAo=",
+   "pom": "sha256-Fp3ZBKSw9lIM/+ZYzGIpK/6fPBSpifqSEgckzeQ6mWg="
+  },
   "org/junit#junit-bom/5.10.3": {
    "module": "sha256-qnlAydaDEuOdiaZShaqa9F8U2PQ02FDujZPbalbRZ7s=",
    "pom": "sha256-EJN9RMQlmEy4c5Il00cS4aMUVkHKk6w/fvGG+iX2urw="
@@ -2056,14 +2221,6 @@
    "module": "sha256-9+2+Z/IgQnCMQQq8VHQI5cR29An1ViNqEXkiEnSi7S0=",
    "pom": "sha256-5nRZ1IgkJKxjdPQNscj0ouiJRrNAugcsgL6TKivkZE0="
   },
-  "org/junit#junit-bom/5.11.0-M2": {
-   "module": "sha256-hkd6vPSQ1soFmqmXPLEI0ipQb0nRpVabsyzGy/Q8LM4=",
-   "pom": "sha256-Sj/8Sk7c/sLLXWGZInBqlAcWF5hXGTn4VN/ac+ThfMg="
-  },
-  "org/junit#junit-bom/5.11.3": {
-   "module": "sha256-S/D1PO6nx5D9+9JNujyeBM3FGGQnnuv8V6qkc+vKA4A=",
-   "pom": "sha256-8T3y5Mrx/rzlZ2Z+fDeBAaAzHVPRMk1uLf467Psfd3Q="
-  },
   "org/junit#junit-bom/5.11.4": {
    "module": "sha256-qaTye+lOmbnVcBYtJGqA9obSd9XTGutUgQR89R2vRuQ=",
    "pom": "sha256-GdS3R7IEgFMltjNFUylvmGViJ3pKwcteWTpeTE9eQRU="
@@ -2088,6 +2245,10 @@
    "module": "sha256-6Vkoj94bGwUNm8CC/HhniRKNpdKFMJFGj8pQQQS99AA=",
    "pom": "sha256-16CKmbJQLwu2jNTh+YTwv2kySqogi9D3M2bAP8NUikI="
   },
+  "org/junit#junit-bom/5.14.1": {
+   "module": "sha256-J4rLEczJmYaUIkOG+W+0lBoi7bQstEbJLg8fMwFLa0g=",
+   "pom": "sha256-AbAd+jZlULQKxXYFSKfXKLYQnRfEUeg4ZNHl4M6GLJQ="
+  },
   "org/junit#junit-bom/5.9.0": {
    "module": "sha256-oFTq9QFrWLvN6GZgREp8DdPiyvhNKhrV/Ey1JZecGbk=",
    "pom": "sha256-2D6H8Wds3kQZHuxc2mkEkjkvJpI7HkmBSMpznf7XUpU="
@@ -2163,8 +2324,13 @@
    "jar": "sha256-XFRC+KqqjwPfA+SGKg1pIF0bQfXtv31ap6JIamHeSbc=",
    "pom": "sha256-AaXP6bnbkv1GSZ3oA2e7JtreMj/DH4cMyT8ArLwWRs0="
   },
-  "org/mongodb#mongodb-driver-bom/5.5.1": {
-   "pom": "sha256-Lmi0Md1roLUrB4MvkVQFmDgavpziuHlScg4b9IpwNhw="
+  "org/mongodb#mongodb-driver-bom/5.5.2": {
+   "pom": "sha256-JZSmP+KZsjHCwbI/2OqNy6ale8H+GNVEsZZtaeySlPo="
+  },
+  "org/mozilla#rhino/1.7.13": {
+   "jar": "sha256-kx3aM3idjgBP9bVHjuPW0iQwXeMwxIJm33w+SdUvxgY=",
+   "module": "sha256-dfUUBt5OtQi3YU3k8rRHRHVw0fY9vZDFnYdlXjaB4vI=",
+   "pom": "sha256-Btt8NWAQL2KnGeKxTXUINgMTX+Ri85ExT2c62Qm3rkw="
   },
   "org/objenesis#objenesis-parent/3.3": {
    "pom": "sha256-MFw4SqLx4cf+U6ltpBw+w1JDuX1CjSSo93mBjMEL5P8="
@@ -2173,25 +2339,6 @@
    "jar": "sha256-At/QsEOaVZHjW3CO0vVHTrCUj1Or90Y36Vm45O9pv+s=",
    "pom": "sha256-ugxA2iZpoEi24k73BmpHHw+8v8xQnmo+hWyk3fphStM="
   },
-  "org/openjfx#javafx-base/21": {
-   "jar": "sha256-Vf2BMMTI0arWL8sNoVTX5XvDaaafW0BFTnxMEcoTVys=",
-   "pom": "sha256-55O+wT72uWDvlqi7n+xCtmxu6Xi3hHIRbdQQqvrXxAI="
-  },
-  "org/openjfx#javafx-controls/21": {
-   "jar": "sha256-g/sh712bKpeWNVuZlHtIZK6HrgNn7fExUmTTmPzsCH4=",
-   "pom": "sha256-c/JBHyrDOyi6kTGBS9uJ1V6+HMOt7ybpzk6UxMQ0GUk="
-  },
-  "org/openjfx#javafx-graphics/21": {
-   "jar": "sha256-DGVSPsJ4ELRWqC6ht3MXitAAS7RXDmgSWtYMp/cu6sU=",
-   "pom": "sha256-E6Brj8cyw2qKmSb5hVttzPAH2AfcVfkKqdMVVS35ovY="
-  },
-  "org/openjfx#javafx-swing/21": {
-   "jar": "sha256-h39crkAoBObLI28hYPK6qk+nU7uNeVOoP6YM3GT/0Ng=",
-   "pom": "sha256-3DPoBXmhZN2hYGt/AfcSioKMt963tUw0huzIeyqjoD0="
-  },
-  "org/openjfx#javafx/21": {
-   "pom": "sha256-5/mWncVyN6U3NPUSt5d1g9L7WL1pA5SJ4wXfR1LDhmw="
-  },
   "org/opentest4j#opentest4j/1.3.0": {
    "jar": "sha256-SOLfY2yrZWPO1k3N/4q7I1VifLI27wvzdZhoLd90Lxs=",
    "module": "sha256-SL8dbItdyU90ZSvReQD2VN63FDUCSM9ej8onuQkMjg0=",
@@ -2203,14 +2350,25 @@
   "org/ow2/asm#asm-bom/9.8": {
    "pom": "sha256-DaHcsibmzf2ttNrFkZFruRe1c3RnTZG9LxMAMTe0FSA="
   },
+  "org/ow2/asm#asm-bom/9.9": {
+   "pom": "sha256-D6JzNvp7YpI8qb3GlSbr5xKjv7H37ov3bEoLP4XxnWI="
+  },
   "org/ow2/asm#asm-commons/9.8": {
    "jar": "sha256-MwGhwctMWfzFKSZI2sHXxa7UwPBn376IhzuM3+d0BPQ=",
    "pom": "sha256-95PnjwH3A3F9CUcuVs3yEv4piXDIguIRbo5Un7bRQMI="
   },
+  "org/ow2/asm#asm-commons/9.9": {
+   "jar": "sha256-2y9vJhULvnwSZga0oRUYNrzCKh4FpCOzWFaYvs6ZX/g=",
+   "pom": "sha256-GKXT7xN351RLPKMhDyYTlrmH9gEO9ZHThyra5jEZ7kM="
+  },
   "org/ow2/asm#asm-tree/9.8": {
    "jar": "sha256-FLeIDLfIXu0QHicQQy/D/7gydVMqaolNxMQJXUmtWfE=",
    "pom": "sha256-cUnn+qDhkSlvh5ru2SCciULTmPBpjSzKGpxijy4qj3c="
   },
+  "org/ow2/asm#asm-tree/9.9": {
+   "jar": "sha256-QhePN3XJxj+eXhRGdH0ptOyk2RvW515cQ8+jcqR9OMY=",
+   "pom": "sha256-0BeI7Y5ujiSsr2y0p73MJzNBYlL6oAIylZ4+Lp3xv0Q="
+  },
   "org/ow2/asm#asm/9.7.1": {
    "jar": "sha256-jK3UOsXrbQneBfrsyji5F6BAu5E5x+3rTMgcdAtxMoE=",
    "pom": "sha256-cimwOzCnPukQCActnkVppR2FR/roxQ9SeEGu9MGwuqg="
@@ -2219,16 +2377,17 @@
    "jar": "sha256-h26raoPa7K1cpn65/KuwY8l7WuuM8fynqYns3hdSIFE=",
    "pom": "sha256-wTZ8O7OD12Gef3l+ON91E4hfLu8ErntZCPaCImV7W6o="
   },
-  "org/postgresql#postgresql/42.7.7": {
-   "jar": "sha256-FXlj1grmbWB+CUZujAzfgIfpyyDQFZiZ/8qWvKJShGA=",
-   "pom": "sha256-qCA7TCFN12Zi0VIdwZaeUYszcJ8IL9nNgTjP9MNpQMw="
+  "org/ow2/asm#asm/9.9": {
+   "jar": "sha256-A9madK0e5ccTNO9nQ39O9P40iMqnyW2GRavHPI4gF9Q=",
+   "pom": "sha256-z4Ye8edF1XFUr3muFN80DtU0Hl3NAVfO/NLrfxqgXFc="
   },
   "org/postgresql#postgresql/42.7.8": {
    "jar": "sha256-KjKp3LxC1npQrToN5e/RAsjSvkZyAEXyy9ZonxYKt8c=",
    "pom": "sha256-gSWAq7t1dry37do8TLITXVleqFcIOstggFeYNRhUr5M="
   },
-  "org/projectlombok#lombok/1.18.40": {
-   "pom": "sha256-1nxojbairP4dHNGr2cCKgSec4IFnu6k5gG+CqijxcF8="
+  "org/postgresql#postgresql/42.7.9": {
+   "jar": "sha256-iPH8OZLoDsOwSPeYAw6aAUqkeDxAr7VtPnqH7grfFm8=",
+   "pom": "sha256-UYbVaAzMRJZ49CxRC6Le7caVimN9rU8CyA/c6VpCKKY="
   },
   "org/projectlombok#lombok/1.18.42": {
    "jar": "sha256-NIik6ZlMJllrqs7r7ljK02pQ472uxb5ytYNNPDtWAwY=",
@@ -2237,6 +2396,25 @@
   "org/seleniumhq/selenium#selenium-bom/4.31.0": {
    "pom": "sha256-j6Ed533w4ozCMO4s/T+Hd1vI5CXBKsA6PYdaG+8l9rg="
   },
+  "org/simplejavamail#core-module/8.12.6": {
+   "jar": "sha256-NuY0mVxejiFj/e5kLsZ7PrSiGqlfhmnZsH/J1iISemE=",
+   "pom": "sha256-9zElCIKeM4RyAVzY7GGHijdwpfcZkXvIzfkAPYhQf1E="
+  },
+  "org/simplejavamail#maven-master-project/8.12.6": {
+   "pom": "sha256-NHqvY09NjOoMaIP91xB8Frm2XpMwBFGI9/pmyUsDaAA="
+  },
+  "org/simplejavamail#outlook-message-parser/1.14.1": {
+   "jar": "sha256-yM6MEq2KuqDGRiIFMCDzYYZF7D8lcUATporrK3qSN/E=",
+   "pom": "sha256-fGTspk0c2Apzl8BekhE/kHfRuyl7ARR0YPgdecS1dgk="
+  },
+  "org/simplejavamail#outlook-module/8.12.6": {
+   "jar": "sha256-r8Sjm1YvEZS2LKmRiv3pNsIHNDpm9WIoHzVi3sfUTbY=",
+   "pom": "sha256-sjahTWBashIWL2h5XtxdCd5DwE5mLNUAxC9GqoTPe1o="
+  },
+  "org/simplejavamail#simple-java-mail/8.12.6": {
+   "jar": "sha256-lKRle+8VXjqiVw9sPF4NvzmRfRCKvPn2koQTht8ddUY=",
+   "pom": "sha256-w8gVH1pAwjnX2luv5gT6CfNzmy9z+8643daTHk2ajDE="
+  },
   "org/skyscreamer#jsonassert/1.5.3": {
    "jar": "sha256-cZCVwH1CA5YTINpZNEHYs7ZDwY6x2Bqpjqkzu36zUbo=",
    "pom": "sha256-xqiAc3trPIon2aBcYEhTanpwuzUMuR3OIza2cQorpig="
@@ -2255,9 +2433,9 @@
   "org/slf4j#slf4j-parent/2.0.17": {
    "pom": "sha256-lc1x6FLf2ykSbli3uTnVfsKy5gJDkYUuC1Rd7ggrvzs="
   },
-  "org/snakeyaml#snakeyaml-engine/2.10": {
-   "jar": "sha256-yZ2f1mx8JR2IGpzZUIm3yARMKaGwKYPXA2mBvUNU7Dc=",
-   "pom": "sha256-VhQsopiYjPZNplrivcGYNJIdc411qyN2Go+sS19YMUk="
+  "org/snakeyaml#snakeyaml-engine/3.0.1": {
+   "jar": "sha256-C2OMiAYRIhXgLljpXL2emmnUvVQJkfR1U9BTkZmUzJQ=",
+   "pom": "sha256-A1Wc/HGvjvSvgzhdJdk78438ekMWm4Pe/HCs394Uttk="
   },
   "org/sonatype/oss#oss-parent/7": {
    "pom": "sha256-tR+IZ8kranIkmVV/w6H96ne9+e9XRyL+kM5DailVlFQ="
@@ -2265,55 +2443,55 @@
   "org/sonatype/oss#oss-parent/9": {
    "pom": "sha256-+0AmX5glSCEv+C42LllzKyGH7G8NgBgohcFO8fmCgno="
   },
-  "org/springdoc#springdoc-openapi-starter-common/2.8.13": {
-   "jar": "sha256-M+rkcgDh5P9UlAgxPLNbYKdt8DCMXMks8nThVtLOows=",
-   "pom": "sha256-4tBQX/F71sRvj7zc7winrRJxSxRwdT0g4YDdqGPvKk4="
+  "org/springdoc#springdoc-openapi-starter-common/2.8.15": {
+   "jar": "sha256-uXfRbS+M66wR6T/Y8o/NPnnarL0YfcNVdVWueR7a+9Q=",
+   "pom": "sha256-6El2GU9Q9Y28v/Zc/Fqeme5Rkx1lsYo8opRjJ/YtOfM="
   },
-  "org/springdoc#springdoc-openapi-starter-webmvc-api/2.8.13": {
-   "jar": "sha256-7QnH/ntKaODgQI+JsVf2B+EOk3SBUGfePQRnWrzh5Lk=",
-   "pom": "sha256-5RyogtLOFbPU7FlLyerioJP6wr0F6v3eJqpgZgx6UeY="
+  "org/springdoc#springdoc-openapi-starter-webmvc-api/2.8.15": {
+   "jar": "sha256-9zFY1AP6MM13xNHJMinejeRuk5TgT+kKowcSqjL+Eag=",
+   "pom": "sha256-l1p3/VDobra2ZkiwQGESbBt3+yt9645nJkznZgSOqyQ="
   },
-  "org/springdoc#springdoc-openapi-starter-webmvc-ui/2.8.13": {
-   "jar": "sha256-o2IMpGTNmoBZqO/w4Cy76pB3bLocrFGNBSSiz9qSdds=",
-   "pom": "sha256-syIsNO8DnmqmHUYGiqerptbuctAHlhy+7QNxiW0VItw="
+  "org/springdoc#springdoc-openapi-starter-webmvc-ui/2.8.15": {
+   "jar": "sha256-nZerCNTNCSQ0TQCkAr1vfRvvZhWQ6WusIwaodnTJfds=",
+   "pom": "sha256-1WWtugNEiujx/i6e5j9r6YegniY6LlIJuioF8z+j7t0="
   },
-  "org/springdoc#springdoc-openapi/2.8.13": {
-   "pom": "sha256-LFzzMrdkBASfv5V1i6b5P55onbtoCujHXRjh5qhQq1g="
+  "org/springdoc#springdoc-openapi/2.8.15": {
+   "pom": "sha256-AUIgiMePzP5b9+hoELJ27aawvS+8yX2sBZqdNrV4K2I="
   },
-  "org/springframework#spring-aop/6.2.11": {
-   "jar": "sha256-kebNQgzWAaNNxB/DM2TP531Atige5HKgty1DeR8God0=",
-   "module": "sha256-sMHNV5DNZ8dbf8aMGF3OfRVkAKwID82AK9X4MV/VkvU=",
-   "pom": "sha256-82mKE9Vu1+yEg9+X0VqeFQkJlqxGMErQym7RDe0jJXo="
+  "org/springframework#spring-aop/6.2.15": {
+   "jar": "sha256-CYLXdC5wdS6uHpbRAEfFPQxI1B+4GdB2Qy0hVM7qzJA=",
+   "module": "sha256-JFMrJqYHISHQOyMY70ZDTd0/k52rDeEdGI8FsUqQY+I=",
+   "pom": "sha256-U0eV77ORTS5oEbLHT7ouUf9f7iroQPKBF8iTTBeG8s4="
   },
-  "org/springframework#spring-aspects/6.2.11": {
-   "jar": "sha256-FfrOVwy7oYcDI0pC9j69nkwFvLg4nE+rdUxK7bfkjJI=",
-   "module": "sha256-KgmjKkHzsLctDBFgRACE5WV0bIRVZ/Aajh8Njq05SFQ=",
-   "pom": "sha256-2+AdZU3o2oPbg+NkEUU7EJ4gGi63GuNJq97rpzGzsls="
+  "org/springframework#spring-aspects/6.2.15": {
+   "jar": "sha256-Paf26bIM7JXeoWQvWgS9Vaswi1qGzZRZ3gc3Ag5SrDw=",
+   "module": "sha256-y8+lEEOHfEGr3uJZqaQpiu1wgSQdRQgyhRfiyHloVkE=",
+   "pom": "sha256-RxK/mRc7uXU9zg6RkTBE3VmJJRerudxnxbJLXqX/cOw="
   },
-  "org/springframework#spring-beans/6.2.11": {
-   "jar": "sha256-+bpd7e6UlHsR2TAgn/GhK76eKLG09zxbrrovs/4y0I4=",
-   "module": "sha256-k+zH/L7zVq16cFX2DBDSZjgmqMXpyR+tgACC0ARgI9g=",
-   "pom": "sha256-k+RAp2lj2vbtaL4i+67oojhCKdi+X9x6vpRjno0Ykuw="
+  "org/springframework#spring-beans/6.2.15": {
+   "jar": "sha256-/7qFQvZ5myr73L2nFeGFy1O7HUlzibohAvlQiNFWTCw=",
+   "module": "sha256-7kXprclh/5+Rv6R17aK3vVLW0uoPdJmhKkAI8unis+c=",
+   "pom": "sha256-0eA5CbmfAyqPOnjDjawnhiz/+VHknr05VnsP7qObJGc="
   },
-  "org/springframework#spring-context-support/6.2.11": {
-   "jar": "sha256-GjOYhZAcRroSgH5zZmTXpQNfmxsvx9HvHeavIUfcU2o=",
-   "module": "sha256-apZD0bc/vQoIUULt2IYojVSodc0Oy6i7Uefm1+PtOMQ=",
-   "pom": "sha256-xgOfMwfze+RiOZyeAcPmTFaZ/CCc29jRJfeXhl1SZKE="
+  "org/springframework#spring-context-support/6.2.15": {
+   "jar": "sha256-ZabHZKDoDE2bpRzMaWC3CbBLqkOCtncQQoag5V7iCLE=",
+   "module": "sha256-/vzw3wXAedYnn2Sz4h/uB21tn/rOCohe8g/lyO+GM+E=",
+   "pom": "sha256-Dj9mdUuX2p6SNrUfPOfqgmJlJ/ZLZUiAj/4X5XtRWQ4="
   },
-  "org/springframework#spring-context/6.2.11": {
-   "jar": "sha256-oscy/OiyTq18r0ohoVcWe86ZEEhjiAXPEnel7WpWgFc=",
-   "module": "sha256-GDjlNeVSQHG/oY7xsX/AiN2PQQZo9KNsJz1hdiuR6WU=",
-   "pom": "sha256-dkKRXfH6vssCUrnmY74mKsWjfZ4KTDBaozJZBDV49Cw="
+  "org/springframework#spring-context/6.2.15": {
+   "jar": "sha256-EVehzmgQxKwytfB7NcFpxX4kiaBrTtCmu1pWRUb51Sg=",
+   "module": "sha256-k7bp4coUNxdTT+7us8XYZxl/1rGziXF64v/kyL4hBDc=",
+   "pom": "sha256-JEyylmZqdv6WcN/Uj4jhjyC0jRMNJePQAUamKhQrCpU="
   },
-  "org/springframework#spring-core/6.2.11": {
-   "jar": "sha256-od5v8tiMBUQkaDYLifiBt3/3o5O4zVsdV1h1ay4kf4o=",
-   "module": "sha256-GeuETmap4UhDGB+BSyNfaQsgGoEuGyxleiHAfkpP6+M=",
-   "pom": "sha256-/WrFgJ6d9jy0KXDViNyiKUPzRFfbusSi/pDh9axiVJQ="
+  "org/springframework#spring-core/6.2.15": {
+   "jar": "sha256-7+vtYJkq7wC/uIhx6OpZBChCWqQtTNvty4jKPkfPBbA=",
+   "module": "sha256-u6GcNNaHEXLme+gXreYVmNHYVJQS5nHVM35WPPEMJUQ=",
+   "pom": "sha256-sY2BOckW6c7cMVOKFTd+HYBJtNd7EUxFLObPT/IK/nc="
   },
-  "org/springframework#spring-expression/6.2.11": {
-   "jar": "sha256-D9h1OxrYYQGaseHO27qCwTVLqwMT8MhQl5nt0/yYu7M=",
-   "module": "sha256-aO5i7ynJA9t3vIw4YwrItFGqVuDGKN0XW6echx1kCqg=",
-   "pom": "sha256-sJ5mW2AlDiI11OwnMVKkWoYzhDnMkgk5/JbQdORdoIQ="
+  "org/springframework#spring-expression/6.2.15": {
+   "jar": "sha256-JdXyYvyiuLMFaODAU5DYBLd6nLd9dd9x5X0RFXLufaE=",
+   "module": "sha256-DrA9HHFMZKAnGdBF6l6Dq10HX1wjHgg0cvok8xAm+pk=",
+   "pom": "sha256-L0Xg8AAOqZYI4ZiiWvM2yWlBkdsjvIVMxRLLY+5Mc6Q="
   },
   "org/springframework#spring-framework-bom/5.3.25": {
    "module": "sha256-bPPIDzsrxVO0LptyC/9x/bBxUmy4kMVwkz2deAd2JQ4=",
@@ -2327,194 +2505,171 @@
    "module": "sha256-+ItA4qUDM7QLQvGB7uJyt17HXdhmbLFFvZCxW5fhg+M=",
    "pom": "sha256-9tSBCT51dny6Gsfh2zj49pLL4+OHRGkzcada6yHGFIs="
   },
-  "org/springframework#spring-framework-bom/6.2.0": {
-   "module": "sha256-8KnavGjttkVgoh3q0GDDB1D8qckDYQYgonMZs4oewCA=",
-   "pom": "sha256-c9YvN2lzSpSUY+hXhSoVS6qroJ0Mdm40QQZs/q46fsQ="
-  },
-  "org/springframework#spring-framework-bom/6.2.10": {
-   "module": "sha256-c1FObtnw4rZ83ukm8QT93yc0vPtI5eZEPo1qwbs3UFc=",
-   "pom": "sha256-NUCFKBQ8D99ynzuC00PuBaAReU3+E4oMrer86pOsh08="
-  },
-  "org/springframework#spring-framework-bom/6.2.11": {
-   "module": "sha256-CpCQd40hWMhxGLTb2XElGZADlmC9W9tl3cZxABZsy2g=",
-   "pom": "sha256-08QBQ/EqLgPvLUscIjYsQoEg4WLsK7pqzTuuITx2yAk="
-  },
-  "org/springframework#spring-jcl/6.2.11": {
-   "jar": "sha256-pdkpI7ZYY3xixIHcROqwKa/BuBaxDY0P2l7WNxXzz4U=",
-   "module": "sha256-HkXgaDrLoCn50ftWGqWlTqdAzHqAMMt6WDeOs6C92RQ=",
-   "pom": "sha256-zgEwE3kvwGe6DSZsqA1M01YzSIMgNHWWEzniYk432LA="
-  },
-  "org/springframework#spring-jdbc/6.2.11": {
-   "jar": "sha256-AeY+C7YIWbpkJ5mY/RYZtK2PrQ8SfMhCccdlLgDuapg=",
-   "module": "sha256-IYAbYsOsu/82HhLrAE2OXLoyvd54Nla5NsyrFynMz5s=",
-   "pom": "sha256-XtIBWkoTqza3i4hGBLheuWny2SxTYWg9bRJInaqaXs4="
-  },
-  "org/springframework#spring-orm/6.2.11": {
-   "jar": "sha256-48hl+V9Wh1gk2sB4IPmgWJ71ZQmEP9yWWFgmCX3R9lQ=",
-   "module": "sha256-0ys0CFYCz/Y8RcR6T6aoLwqpncA5Duw719dOHZBdXnI=",
-   "pom": "sha256-jOJ/RS3t5f589PFTZb1tkqIaqRb3rdn8Kt+f6LEHqaw="
-  },
-  "org/springframework#spring-test/6.2.11": {
-   "jar": "sha256-p1b92xbFhHVxHlYkW987MSlbLK3sV58t7O/2Vzd5B/g=",
-   "module": "sha256-PTt9t2JoSRU/idT7ucxohpC3XbvJ2HHpGnRpAMEph6k=",
-   "pom": "sha256-kRhaG/dP2qBVPg2DlM2CS3eL2SsQVJWSPlpydGX8YWE="
-  },
-  "org/springframework#spring-tx/6.2.11": {
-   "jar": "sha256-3X6zUUpRyR5WWkyh57Fw91E7TaVtb3ghrITLMtxPuxY=",
-   "module": "sha256-76P8C+orwx4AVhS+NDJv/D0zy4bjqvDQdcXXSSXJnmg=",
-   "pom": "sha256-ctNvbwZVTvkv0nk6jgLUagQfu0/3YwCG5qBhn28h21I="
-  },
-  "org/springframework#spring-web/6.2.11": {
-   "jar": "sha256-uKcACsaN6lnyCBSL9AoeAs8/H2wSDp62aW19RvV9ftA=",
-   "module": "sha256-TIYqFLUpD1n9v+3ryLHoMkJFkX4KV6Za+u8MzFW7+48=",
-   "pom": "sha256-uYvPX2zkJ2NQtFugsDwXnWTOw6x8AfvK1p4GU4SWUJE="
-  },
-  "org/springframework#spring-webmvc/6.2.11": {
-   "jar": "sha256-wZSZcLJwKAn7hbr6Hjs8bmio5pJI53zXfN4nP7JNsTk=",
-   "module": "sha256-SylSXGD/yiMIlqwdd2BynrWxnTHBX13572KjyJbotFI=",
-   "pom": "sha256-UabjLkcF4K/tpzTu7rxANXomJ6B2cr1nLda+U+au9As="
-  },
-  "org/springframework/amqp#spring-amqp-bom/3.2.6": {
-   "module": "sha256-xGWJNtXHpd3wIdfoIkUwP4P4Fwze5QLrVIfwpb5VW8A=",
-   "pom": "sha256-d/uyfjFp2vGY15bSQkMEOVdyCmc7/HUmUGUvTouvhVM="
-  },
-  "org/springframework/amqp#spring-amqp-bom/3.2.7": {
-   "module": "sha256-MBkJUPEkJH+2PqI3V3O6SSMxO85Imm4Hcyr+tpfFedg=",
-   "pom": "sha256-lAKzfWI60XEwwn0GCUx4MEr40Y3OeVxz3N8GHkO2O10="
-  },
-  "org/springframework/batch#spring-batch-bom/5.2.2": {
-   "pom": "sha256-SJs2UNjohLCPgk5pY7T9M/GIrgTewdAIIP4Ap939nsE="
-  },
-  "org/springframework/batch#spring-batch-bom/5.2.3": {
-   "pom": "sha256-6VnooxK1etQJlfX8nPc75fQLg/kN+fBTj+GLvQie1Yw="
-  },
-  "org/springframework/boot#spring-boot-actuator-autoconfigure/3.5.6": {
-   "jar": "sha256-8H/k8Q4MyollNyRaE6xFB5IQLOA3M80ZUJoKzBDiDfk=",
-   "module": "sha256-dg53jEzvuhRnyWdthAo/PZWukHh6WjSk6TGk2CzoFXI=",
-   "pom": "sha256-eIFBSnXIkARJiHmszY+c5TQY1B1cDt4PB1o+WJeKrUM="
-  },
-  "org/springframework/boot#spring-boot-actuator/3.5.6": {
-   "jar": "sha256-sGFD02WjN99RcxGf6NaUJKdGe1rUImA0t+btOisRwVg=",
-   "module": "sha256-8DqhH7E2OiZY/H7K7KpIMHI12ulfguxXaBLDJW+wptc=",
-   "pom": "sha256-BzqDRyGVw2uafpIQJjEEKN76dKJ8YHrGPuhjRZD3SQg="
-  },
-  "org/springframework/boot#spring-boot-autoconfigure/3.5.6": {
-   "jar": "sha256-H4KEzvr/swGNgD5MnPBl6qiNw+CamqKr6o6HaYGxvno=",
-   "module": "sha256-z6nw4MZ/p3+1fbv3IHqlktfK5WLTXXzufXPNbAZ1le0=",
-   "pom": "sha256-BeUbT7Ytvjc9GjKvi5O+fdReaSEXaX9bhsgyTBedKr0="
-  },
-  "org/springframework/boot#spring-boot-dependencies/3.5.5": {
-   "pom": "sha256-JW/xEsc3m2TpHI3usCT1DICSEuXCGTSK7ERkffOGxZo="
-  },
-  "org/springframework/boot#spring-boot-dependencies/3.5.6": {
-   "pom": "sha256-v3qNPijKN1rdC0gQBAXW08VEcd4Cds58TwDE6v8hoPc="
-  },
-  "org/springframework/boot#spring-boot-devtools/3.5.6": {
-   "jar": "sha256-62XlpR2nEQ8739cI+26jbYR8Nje2nBrHApjhrKh3l/8=",
-   "module": "sha256-OFv1k4HC99tB6DLdzBKP3gHUByy3XhkoX5Kof453HRw=",
-   "pom": "sha256-Pz1lutZExgY5dlms93J9dDTtLpAhTOq3XnrT2f1r/eU="
-  },
-  "org/springframework/boot#spring-boot-starter-actuator/3.5.6": {
-   "jar": "sha256-tiu0Sex4RaKCvNCBqUE14CF38iUuK9M9vkbguX0Ee9k=",
-   "module": "sha256-iDk56qJvP/atjA9U2IeBrLFb4bUGinhvjZpu44JW9+Y=",
-   "pom": "sha256-xx3z9h8cvqdtLwXsLEIhH0RSax6mhAAUVmPgPPUEGEI="
-  },
-  "org/springframework/boot#spring-boot-starter-aop/3.5.6": {
-   "jar": "sha256-aNMDHc4g9viBWwJ/pdp4a7Dll40Qkrvv7IZG7FEDckU=",
-   "module": "sha256-baLXhweqg6Lwm8g7FpuIConDcxAiecuugJhusTdsuV0=",
-   "pom": "sha256-sysnQ3p0FQnNpmPr9AoZA6QMbToBClMvcY1QV7k7wsg="
-  },
-  "org/springframework/boot#spring-boot-starter-cache/3.5.6": {
-   "jar": "sha256-6Wc/lIU+N8g+nsB9zawy26cbmWFFCyvM4Rn+mnthB/c=",
-   "module": "sha256-Gs7Dwvj9GFUzLu9xEsM4dfh88yfDzQt3/isyk7gGXnY=",
-   "pom": "sha256-H6aXxoPd5V9HE7sVijKgZkX6Bk7kDjpwkSnBu+kCux0="
-  },
-  "org/springframework/boot#spring-boot-starter-data-jpa/3.5.6": {
-   "jar": "sha256-lPj8vs//XnmuFMHou7MCjgCYn/dms8Uo1sVSPxPidwE=",
-   "module": "sha256-I8eRrBlXbIhSOQ4pzFQ7xP1caOQFjRbqLxQF0HflrnA=",
-   "pom": "sha256-9Cdp6+j2cGkytMmPOmubqsRjB/qyQLMETa3B+3SFAuQ="
-  },
-  "org/springframework/boot#spring-boot-starter-jdbc/3.5.6": {
-   "jar": "sha256-6J4RbKgXrRsqO0LOUaef2gs3t0YohBYYUJhmiyx7pOs=",
-   "module": "sha256-bspwsxxRhtqUwbJ6O14QFo0Bwmdnzi1+LQ5AMTE294c=",
-   "pom": "sha256-nuQ4jNgYSKbdcWzimyfXqrubE1ssaMgSBAKrR8W4/GU="
-  },
-  "org/springframework/boot#spring-boot-starter-jetty/3.5.6": {
-   "jar": "sha256-VnLzLjtap5SlEw7n2z6338S36w3Pq8IyrsII3Tu8zww=",
-   "module": "sha256-j2832wbP3qey3rE+x7k8Nj+9F5MsCFJ2fbCwNjQNUDs=",
-   "pom": "sha256-Da0531Ms/nZ2qbwZIGnNcK4dtokq1jstsvEmINb5JaQ="
-  },
-  "org/springframework/boot#spring-boot-starter-json/3.5.6": {
-   "jar": "sha256-AYCH41NMWoFMgKJ9hVdoPtk2qVk5/ko+GActSl76zyg=",
-   "module": "sha256-FLN/fLYCc6WjRFTlrznhbTG6hCqfQsEeWNs6M410gcU=",
-   "pom": "sha256-AJTi+2GaDc7FeGRq17pA8ox2l/gspp2cH6MWI3va598="
-  },
-  "org/springframework/boot#spring-boot-starter-logging/3.5.6": {
-   "jar": "sha256-5okt7zUuVq5hInS3aM8p665xgQQzVgsSwhd6qqg2IIA=",
-   "module": "sha256-AVaBcXFkfdD98MjRlpKl8HkmElRFXH+M4n4B0rhHlsE=",
-   "pom": "sha256-9RSDFirdtqEE0f3WKGI1qV54g9jNOT2OHZKr8O+3ly0="
-  },
-  "org/springframework/boot#spring-boot-starter-mail/3.5.6": {
-   "jar": "sha256-51FycCnoLK4hHYnjMdUk83MPgC1vgO1d70StjEVycwE=",
-   "module": "sha256-ixcdg+whNvv0+IwdYf0SbIv48DdkT2h4cYPS/3yUlrc=",
-   "pom": "sha256-z6gjg7XxtORsG7htUK4ZrYkTzqxSirskoA9PB/chHNY="
-  },
-  "org/springframework/boot#spring-boot-starter-oauth2-client/3.5.6": {
-   "jar": "sha256-+Pzuvhq1YhAg/ss0Qz1dpbD0pHyyWh/RGPoydLr8zC0=",
-   "module": "sha256-nsHS+zhRD8ZCcioAaZ7iXB0N3hNOHVio+7iK5TcER6I=",
-   "pom": "sha256-VakA8WMs7q/h5ZgSvc/fDv2RJmmK63olufw9kdYSO0c="
-  },
-  "org/springframework/boot#spring-boot-starter-parent/3.5.5": {
-   "pom": "sha256-BPkIZ96YOw5Nf+wFxAHTQabhYOEXtgnmTC58qJEQ9Qc="
-  },
-  "org/springframework/boot#spring-boot-starter-security/3.5.6": {
-   "jar": "sha256-EF7vzf5FgwMTkd3CgWbl0JDlb89hJdtYU35ECo34moM=",
-   "module": "sha256-sB2lvRSXgrZDtrYLJ7vgrLbAR1NMNp5qTCiz/aBiFn4=",
-   "pom": "sha256-rzg/J050slJCsR9o3KbVOnHUOqs4dplfjVy84p/8XMQ="
-  },
-  "org/springframework/boot#spring-boot-starter-test/3.5.6": {
-   "jar": "sha256-w5rNH2TB5klRHZaFT2xZVWLA3Sr0qhIZA/SWgneS1d4=",
-   "module": "sha256-ounEDJp+NivBQ2DRiz+qEiBwN2X3pT7j2g9Lq/DEXPs=",
-   "pom": "sha256-IvoLlLamqEOa/Baw2GMIR9PIBYheEFAGwbCKKzIJrfw="
-  },
-  "org/springframework/boot#spring-boot-starter-thymeleaf/3.5.6": {
-   "jar": "sha256-ZlBTFak5IiEEGDY04tgJZjQ12mhkMZRhhl5L9r69h8c=",
-   "module": "sha256-oW5jSyI+8C9uXom+enIbMHZHKxAbrJERwdxHNzMXe5c=",
-   "pom": "sha256-sWCeF/Vy2ra95gt7VEdX5y1+Ymw022gnPUr0GTTwjcg="
-  },
-  "org/springframework/boot#spring-boot-starter-tomcat/3.5.6": {
-   "module": "sha256-5aFqwTsj1U7bQllBY0Kuhb/YRMPot6OkYjv35bDeHkQ=",
-   "pom": "sha256-vyyKpcoYnApfHjaJhSag4p0y+pmoO2PXJoQkb7pNbUs="
-  },
-  "org/springframework/boot#spring-boot-starter-validation/3.5.6": {
-   "jar": "sha256-DRfOG0LSoqPPaf1oyFVCSWk6fLttbpY7qaE62upnED4=",
-   "module": "sha256-y7PZCFpNpARUSnEYS4u9QCExbW4ikkSVhj21JsnwMYQ=",
-   "pom": "sha256-E7CKduKyprB9O3rdyoocbkrFpoJgCx9Ba1MKm5Qf2t0="
-  },
-  "org/springframework/boot#spring-boot-starter-web/3.5.6": {
-   "jar": "sha256-OHMLzYhXUoJM2sIMvtjm5D/y+YJ8OimZvvScgjaOz4w=",
-   "module": "sha256-3ABtorxARa/eVgoN+aR67kUf+fYeBrb6Vn8VKNTwaKQ=",
-   "pom": "sha256-FMvZ0FSB5bix9Rs5UIHcNE64gzZu2QzMjFU2E9yzepM="
-  },
-  "org/springframework/boot#spring-boot-starter/3.5.6": {
-   "jar": "sha256-dIWsRnlffiyHJSsoXfoLk2Sisy8koKog667iqIsDsps=",
-   "module": "sha256-eJn0vMZMJI7BYYPhfmywS2reon3XZhS8ZY0gtDChzOA=",
-   "pom": "sha256-XxSN5dxXEaYokb9GARfyBt9TwLSIRiL0GRf399mULpk="
-  },
-  "org/springframework/boot#spring-boot-test-autoconfigure/3.5.6": {
-   "jar": "sha256-bgfu6TZW3i1ZJEBszH9XoCQw7/nE49VLD547tBiKowY=",
-   "module": "sha256-c5Y/tA10kDDe9xi20rK+emLMXA1zNsqOicGMYgwZSds=",
-   "pom": "sha256-ZTOgbQU7tTcxqhZ/Tui+HqQZ8vx/8H+WCV4l0Dzw84Q="
-  },
-  "org/springframework/boot#spring-boot-test/3.5.6": {
-   "jar": "sha256-SU4N8LnMr6NbI/5lB+oD74bAIbuujy/Ffj7b+xaVObk=",
-   "module": "sha256-4TXPeAUTk/FlT50A9HPJKcufGG7eJ6cnJxg8HGpxHBc=",
-   "pom": "sha256-jhlXTbOoRIZ20yffem4AuMm/40gyYSn3jHq8DqRK9Vc="
-  },
-  "org/springframework/boot#spring-boot/3.5.6": {
-   "jar": "sha256-Tmb28xUuFIwCiXfDOrEska44FwG12dmVGIKoTwX/X+o=",
-   "module": "sha256-qVVhgjMpzEFgCen9OtK1ukLi8Wl0i7VNGAwlIgHgrfY=",
-   "pom": "sha256-hsSwoSpIrUO2LRfSe+2LPE0nPnSYkA0yknScnHiu2+E="
+  "org/springframework#spring-framework-bom/6.2.15": {
+   "module": "sha256-EKzuZXhyqORS4PeAAVHCUjxraWLlz2CbgiBVtZmeRbc=",
+   "pom": "sha256-qYkQ2Z3IAezaYISGdbb/KsWI8xmJaAW2MdpjiPPjWD0="
+  },
+  "org/springframework#spring-jcl/6.2.15": {
+   "jar": "sha256-HDLWje7EwGlX4zEdMv8FkK4DhEtJ5cLh2hVCSEEWW8s=",
+   "module": "sha256-uk+M4Nnn3Dnb3Tg+z3wmI2CPhvpIh9aEC053BuXJbz0=",
+   "pom": "sha256-9DqwJv4y60AHbkYHaZtj2X61vxiQNSYh+4TslcoT9y0="
+  },
+  "org/springframework#spring-jdbc/6.2.15": {
+   "jar": "sha256-zr4eDtVfBP1Y8GEQ4NsLRYlU74ovyPFaBz6+k5OLVEM=",
+   "module": "sha256-ChfIHyQMJgE0WPnT5e2HJnycXIm0h1ySy9TcjQJlrjk=",
+   "pom": "sha256-3++pFMki9nAkShLLpeSta8pvLj/t47JlMMtb+oJCR/c="
+  },
+  "org/springframework#spring-orm/6.2.15": {
+   "jar": "sha256-ubhC33gtoJYSSwWPpH1vAe1G44151FcRzgDaqMIDO4c=",
+   "module": "sha256-HF3Uf9KERa4GRAlVvqpspfekFc1wiXG5TKgsRAGi+wQ=",
+   "pom": "sha256-diKRrRkgL5gK4ygzktg6Faq0+t/Kxc+lvp/FftOYvZg="
+  },
+  "org/springframework#spring-test/6.2.15": {
+   "jar": "sha256-1k1L1vUZAZWiQ2NM4p4dK7eJa75Gkoilzy5CRqr76FM=",
+   "module": "sha256-ZrtrvH/5uI9oWVpEyZA4qh7UNt4aUSkFPKc5c0g9qI8=",
+   "pom": "sha256-/zjLtd4LATw8QFoESDncFURolXOC8lUlkNn8W8s5jYE="
+  },
+  "org/springframework#spring-tx/6.2.15": {
+   "jar": "sha256-q/mvzpQ/GPP3asT71liX/dmbMdX8FhbgBoMZwYxSXJ0=",
+   "module": "sha256-gBrC4igQH65mkovz1V4dlAG5/dBM5sadIvg/VQxsdwM=",
+   "pom": "sha256-gYOju+vPXj7WgjBNvI451paZwVuv6h3kN2L29SuMbaI="
+  },
+  "org/springframework#spring-web/6.2.15": {
+   "jar": "sha256-v1UTRd3JWbpjZzupB/bkig+E9S5rYKGawy5f3u1a+Fo=",
+   "module": "sha256-YTTICaGJA1/phzCZiRa2QkcUOvGAyyH3tDgVvGd5LOY=",
+   "pom": "sha256-iVUNaEx5NMXKLPUbyKVwkWy0tuaKdQYeBwa6d/8Itx0="
+  },
+  "org/springframework#spring-webmvc/6.2.15": {
+   "jar": "sha256-EY0WvebqaqNcCQbRWByN6gbd9TZoVFaR9z3u1Cyy6sw=",
+   "module": "sha256-bZmKd5Znd4bLFuB/PZ3rEGa8qOQtEQpGUzA9EvW7FdM=",
+   "pom": "sha256-d8pmksSp853P05Ku52GVST0mtHpXw2LatEzOCWelhpU="
+  },
+  "org/springframework/amqp#spring-amqp-bom/3.2.8": {
+   "module": "sha256-mEnxgFpANREGymKMuolCSr/uBCfm1KJMB01mHtJu0HY=",
+   "pom": "sha256-HVvrbKFOhDBi55aSGTzi7F7IhS5E8RNN248L6mzzNWA="
+  },
+  "org/springframework/batch#spring-batch-bom/5.2.4": {
+   "pom": "sha256-aRsJTkew0gedS1OPnF70TTPE5Hc2RLQYATUNzh7mMwc="
+  },
+  "org/springframework/boot#spring-boot-actuator-autoconfigure/3.5.9": {
+   "jar": "sha256-suWxH6FSw0obiK0zJ3fFqlJwGwznSCmiuVAK36wI6nY=",
+   "module": "sha256-2K3Vi7ga941IGEX2cdyIeR7uP7nMDNVr2Zuiohc6dvc=",
+   "pom": "sha256-A2/NoaPfUCTC1aNh2j9gmGT7IG42OEhKZKH50dJJqw4="
+  },
+  "org/springframework/boot#spring-boot-actuator/3.5.9": {
+   "jar": "sha256-ONpV01nqGLYQHhroSM1aBHuJ1xqcA7uzZWd4aaa3BUo=",
+   "module": "sha256-eGv++cs2B/hsaTDdnFEMjMyiz8yrV4n+91SN6XrgWIU=",
+   "pom": "sha256-oO/foWRVYb7800cZpYGTFG4Dy1/OIXdyEWk/H5ZpvN4="
+  },
+  "org/springframework/boot#spring-boot-autoconfigure/3.5.9": {
+   "jar": "sha256-l/2fl/N6JG2y9TGELzEsTszS9e60hDbHMu4QYTJ6hTI=",
+   "module": "sha256-lgN5yJB2Tclz5t3Jd9OVSUVOYrThLRwSxZ8+PIMYIBc=",
+   "pom": "sha256-2wJY1a9XSjFChfaEYrEQLAOtCLMW5uz9+oWL/FCnw5k="
+  },
+  "org/springframework/boot#spring-boot-dependencies/3.5.9": {
+   "pom": "sha256-pSQYG1a7OBIP2VmJofF7g6BhAqzPYggB5GeH5XZkoE0="
+  },
+  "org/springframework/boot#spring-boot-devtools/3.5.9": {
+   "jar": "sha256-rRQEfHMVTHN91l6HSIggL/1tOnLdDRpEvjmtWTGDWOY=",
+   "module": "sha256-oqXVTIi+SzSHb4nEKzLLAek5USWcBKwJ6/9uloBP1pk=",
+   "pom": "sha256-FWhs12SuGAnf/v23OO5ON1K/4sm5PCrM1agM0VVGU28="
+  },
+  "org/springframework/boot#spring-boot-starter-actuator/3.5.9": {
+   "jar": "sha256-+HrGQUEYchtHDmKXdU8WYPxd0GQgC+ItDUCSP3cqKU8=",
+   "module": "sha256-48RU6GcZNLHMyYns2VhQMMINUmTyVADLn8LQ0yvOMKo=",
+   "pom": "sha256-NKLnmYLRO2SrK+58UMYb9WXwpB2qskeY1TDghd6I+Oc="
+  },
+  "org/springframework/boot#spring-boot-starter-aop/3.5.9": {
+   "jar": "sha256-rKkirwkKonBZoIqJuwT6sdlCOSP6ARwXPih5ue4/RoI=",
+   "module": "sha256-WrkUOa12LdQqEibq/NPyzvE78xgvuACpSVUxbuwOyU0=",
+   "pom": "sha256-4VS0RTpxgAZVpn5H3DDo05MSMEp+AAxRIPsulT6Gu0o="
+  },
+  "org/springframework/boot#spring-boot-starter-cache/3.5.9": {
+   "jar": "sha256-F5UzIkY6QUVUhEDiU/SufAN8Yi1/AmX8GKz8Uh4M67k=",
+   "module": "sha256-O3rbx0jqQIdc7sR/nGnwIIUJvxFcsiooNLxgP7QKeIQ=",
+   "pom": "sha256-zXxt0xP04UDh5CoYMiJ2C8nfkZGqjbOcnmn+5e3oVXQ="
+  },
+  "org/springframework/boot#spring-boot-starter-data-jpa/3.5.9": {
+   "jar": "sha256-xEKcrOgEBTNj28gf8LIFjCDoScxnRaWDE8Ph/hAZ+fU=",
+   "module": "sha256-82A1OVrb1hawJAKBKPxPhdg2xCtPAzVf2nLMDsmaOIY=",
+   "pom": "sha256-HF+O8Ncv6pepUMre64qNquv/gFbyNARdf6a8nzohtwY="
+  },
+  "org/springframework/boot#spring-boot-starter-jdbc/3.5.9": {
+   "jar": "sha256-NvlDg5b3+ugWrTMkVVAzqPh/Vs2wqUS5oITRI5tX/HQ=",
+   "module": "sha256-5qpcjmsWppu0jZJ318KQL3z1s8atQ/VeGlkWII8L8YI=",
+   "pom": "sha256-XbabZDl133AB2FHxJsezANkDgXES3XJATvSrsGN/xVM="
+  },
+  "org/springframework/boot#spring-boot-starter-jetty/3.5.9": {
+   "jar": "sha256-6yatBlTfmLqqO+jhl5PTwZQI9/eSjNk/56U6VZ8ahsg=",
+   "module": "sha256-Onw6jJuqMPG6mqgv4VmDm6VsErTz0CT5lA9Rol7+6Kg=",
+   "pom": "sha256-yL55Po8pPLg6cwvtfE6WQj+gMaCdwScDmIR7rxUNheo="
+  },
+  "org/springframework/boot#spring-boot-starter-json/3.5.9": {
+   "jar": "sha256-La26vX29wvvSD8RDErBBBqkFVXmYCgswCppAW/Z4Jvw=",
+   "module": "sha256-PmtvNe4JX4xWZPLkSXfwr0anh3IWkkC8cmziIv5Pj8M=",
+   "pom": "sha256-9WCmiWAGvh1NRPGrKk7MRAnUgS+G6P0tGXjF4NW/Ozc="
+  },
+  "org/springframework/boot#spring-boot-starter-logging/3.5.9": {
+   "jar": "sha256-9Hf1KnykMdgiB3br1DR9ApgWhp01ML5u37ccW7lCGcA=",
+   "module": "sha256-B6NUYIqXJFapZc5N8hUNDDPvvF8lbh9tdWAursC673M=",
+   "pom": "sha256-GTsk5u6Ew+y7KZANCEa+1f4z+kmdmB76mz8ze6HxYfU="
+  },
+  "org/springframework/boot#spring-boot-starter-mail/3.5.9": {
+   "jar": "sha256-qeJm6i7I86q6rf3mTIRQFPT+KNPa/YgZ5x4Kx15pqRU=",
+   "module": "sha256-QPuBOexFl977THrHQBCb3fD8j9qyoJL4OCZuEYXjh5U=",
+   "pom": "sha256-UQ4DPDjhD+vv2uH2yA/HqSfvRF4foeGdzdjVgjajn58="
+  },
+  "org/springframework/boot#spring-boot-starter-oauth2-client/3.5.9": {
+   "jar": "sha256-t5MKDnHcBe9aVH39fCz7y0a4pU/FZFjaeV1lCLeTWYg=",
+   "module": "sha256-TEmJxJT9GSpLeJDZ4Rn8x3LVZDI9TmoEYzzBBSaIwaE=",
+   "pom": "sha256-TXfB5dTtMMaVoxMCftWh1iZYCqlWRGIrzwKZnmaIowQ="
+  },
+  "org/springframework/boot#spring-boot-starter-parent/3.5.9": {
+   "pom": "sha256-a/8QOCsngra7XFu1eyQrXmfrKlqZTrSNf68ZxYab4o8="
+  },
+  "org/springframework/boot#spring-boot-starter-security/3.5.9": {
+   "jar": "sha256-a20UC4CUEcHmHvMMCMn7misz6z4zSsQ9rrl1dmGGtQ0=",
+   "module": "sha256-flGpaHSTdtg1oqnFynXsqs1ZmFV/VQelr9N9TQ4I1JY=",
+   "pom": "sha256-sJL86JtegS+t1c91nIQyR3BrpId3XLQCQEmKL2v09jM="
+  },
+  "org/springframework/boot#spring-boot-starter-test/3.5.9": {
+   "jar": "sha256-nuT7Zj10sSdRe3Q2sZ5xWLjqMfNZBEBAGW6Tyuy+ATg=",
+   "module": "sha256-h8D/BWkrOYGaXPc3kF1TiFkhJlb7OoSbzUfoFVtu5P0=",
+   "pom": "sha256-PNnxDr51tGi5vXE/SeCN6lAC3vroDcmq5V0SvZVJZzE="
+  },
+  "org/springframework/boot#spring-boot-starter-tomcat/3.5.9": {
+   "module": "sha256-gQwqkys0bLPn22v5BDqOfrXY7rh5mhZW5VXbP80gzhc=",
+   "pom": "sha256-9T+P4+HPlVOZlZghEhK2r+WLvdmGk60+5z1YQGef5ig="
+  },
+  "org/springframework/boot#spring-boot-starter-validation/3.5.9": {
+   "jar": "sha256-YvgLctv0mRBeJKejB6YGXBSHKkMAyIVSEEjo/n2wBq4=",
+   "module": "sha256-b2Wsdd1Icn9VrPDFOH/fGOn4Ub42XazuPlxsR0EOMgM=",
+   "pom": "sha256-PcwtHG9YHEq55RuLj6VVrBodNb61+LQeAInG5hy2ht8="
+  },
+  "org/springframework/boot#spring-boot-starter-web/3.5.9": {
+   "jar": "sha256-1uiaOhxAl6u2M50d2ceOT1phCwhRMoLEozehqzBi1Yw=",
+   "module": "sha256-EOS4P2z3t7DZoYR5wPoN27kBieg6n8b5XDbBz7rDyR8=",
+   "pom": "sha256-S1RWPAXue+GRUvr8qKJiizlnHJtHbIAJlUvKRQuVFJw="
+  },
+  "org/springframework/boot#spring-boot-starter/3.5.9": {
+   "jar": "sha256-v2VTgYd8li+gEY55LMEoPIXCvly9UJNjN9BCIC7ZKq0=",
+   "module": "sha256-9drN/wtAcDiTvUQbIjy7scM/aRz5DAjV0gRlzILstFI=",
+   "pom": "sha256-bSjGyjvkiDNamh2MEKXA4zR8zaEI6uH6dRbIA9GJIow="
+  },
+  "org/springframework/boot#spring-boot-test-autoconfigure/3.5.9": {
+   "jar": "sha256-pXh6q9FytcuRTIKgX9VtM4vp4Mh6dUumWkvnI2/Vksk=",
+   "module": "sha256-nxZg2B88fiIdJ7kO3Dl0/S7p328rBUS7aEImREsz7j0=",
+   "pom": "sha256-Zt8OEiB46gWGU+JFVAXK/WuB4m8j62gRmD0AZaunFmQ="
+  },
+  "org/springframework/boot#spring-boot-test/3.5.9": {
+   "jar": "sha256-Ore0w+b9+h1MX/Dxbzj1pRbUrF5Dd9jhWPVUot3RudI=",
+   "module": "sha256-pDcZJr1NKQYDBu4ImMzzjzh8/ru6xXOU5N3SEGLxspY=",
+   "pom": "sha256-CRzo9hbNeRG9O9o+hYIbnHR34Y7mFsb8h9fzEvOfguQ="
+  },
+  "org/springframework/boot#spring-boot/3.5.9": {
+   "jar": "sha256-9gN1aunwT11LFnzXS+e7JH1VvKXk+FwtFLxS+U48iP0=",
+   "module": "sha256-8coewxBOi7jnbF16C4RdhQUmHbAiYH7joU1y5nSh6sk=",
+   "pom": "sha256-unVMTjipNFkz9hqqCudvreiKEIe6fAWrIj1VfhLDFyY="
   },
   "org/springframework/cloud#spring-cloud-dependencies-parent/4.2.1": {
    "pom": "sha256-ktuXOlcqL1nZIAYhy4EPPShvPfaG4nGCHzgAQgApjk0="
@@ -2522,111 +2677,113 @@
   "org/springframework/cloud#spring-cloud-function-dependencies/4.2.2": {
    "pom": "sha256-JdZFU6d/QWigqkVELGYwQ5V50WBK79Ba66F37gdhE3g="
   },
-  "org/springframework/data#spring-data-bom/2025.0.3": {
-   "pom": "sha256-I88YZ5nTos9fIe7ie1DPv2G0rvCYI8HLjIIb60Ua4jk="
+  "org/springframework/data#spring-data-bom/2025.0.7": {
+   "pom": "sha256-g+s4haEeTK0l/phmsbRouPazxG6LaIc499/nIGqylmI="
   },
-  "org/springframework/data#spring-data-bom/2025.0.4": {
-   "pom": "sha256-vczu6HlJK2ybLXg0nZaQu5KPZJ3s4yd1oo825IdStCI="
+  "org/springframework/data#spring-data-commons/3.5.7": {
+   "jar": "sha256-cCllXaRHL+yBTJsuHCassL3ML0qOpmAnffEUIxbztnI=",
+   "pom": "sha256-iDa7cXYnGlOIbJGlkiu/IgHDVsGsm16H4ej1so5RBnk="
   },
-  "org/springframework/data#spring-data-commons/3.5.4": {
-   "jar": "sha256-Aylf4uPGCTHUYVMTa02ACNnS4L2MegWN2/vF6Wd5ygw=",
-   "pom": "sha256-7b1H5OznwdTRD8whDG4+6SzJoj9KAnlCzuMAWxNayIo="
+  "org/springframework/data#spring-data-jpa-parent/3.5.7": {
+   "pom": "sha256-twJOmG3BnZ69XP3nlD7dxuGv/YGiZBEbR10HiRjo3Lc="
   },
-  "org/springframework/data#spring-data-jpa-parent/3.5.4": {
-   "pom": "sha256-LFcraizO2Bb+g00MeM0fbbpC+H83B6DopxzW8lrGoQw="
+  "org/springframework/data#spring-data-jpa/3.5.7": {
+   "jar": "sha256-N6ExSIL4Ve10LhmEBG1L6qT6YFObMyHlyEkRpCjNs6w=",
+   "pom": "sha256-eVvhps1PxovwtnHLPu9HAkpr7mjDwJ0YuNWdXL923w8="
   },
-  "org/springframework/data#spring-data-jpa/3.5.4": {
-   "jar": "sha256-rLQXmfVABDJ1xgcTtyRF6b9bSlj68s5XFsqdyZPVsuM=",
-   "pom": "sha256-bQSBjGTYXhg8GWEoq+NFFCwzk/g0Wphg0pVlVBphEw8="
+  "org/springframework/data/build#spring-data-build/3.5.7": {
+   "pom": "sha256-Q2ob1qe31va98azYFKck2EgVKWyr+GbNzglwHOGu5wQ="
   },
-  "org/springframework/data/build#spring-data-build/3.5.4": {
-   "pom": "sha256-kCN98A3WjA5vF2U0TgSF8WCvVcaMbAekQ1jzThDoXtI="
+  "org/springframework/data/build#spring-data-parent/3.5.7": {
+   "pom": "sha256-d879+MID97s9X3Y3Ie3IDNJZgb+CWCbFGSblO8YkoYM="
   },
-  "org/springframework/data/build#spring-data-parent/3.5.4": {
-   "pom": "sha256-vchbnVtM8COxWX989sM8b8/vGH8HDVZUtYPoJCxNaPc="
+  "org/springframework/integration#spring-integration-bom/6.5.5": {
+   "module": "sha256-DZzEPBA1cTeJ2HafYmV9AL6HSp/ydY6X8BdswGqgzG4=",
+   "pom": "sha256-Te8vzdfp1OmjFnVTlknaLO8edrDhzKa4XxJLhEOum4E="
   },
-  "org/springframework/integration#spring-integration-bom/6.5.1": {
-   "module": "sha256-XnyXPE08Y1fe4/EGXsw0NcH3jtpwHjb9KWElACxY3tk=",
-   "pom": "sha256-t1WmIh+KFElhjMs6Bhf/N0GDsHbpt+vjv08CX/rA590="
-  },
-  "org/springframework/integration#spring-integration-bom/6.5.2": {
-   "module": "sha256-l2ugH964/eRpQNNUfOAbmZmqyC6rGmieWtGGZCD2Tus=",
-   "pom": "sha256-pWBG3DwvVaIBxxTer0ie6cS5ZBA8QDRlQO55IPkODwM="
-  },
-  "org/springframework/pulsar#spring-pulsar-bom/1.2.10": {
-   "module": "sha256-8U2Si4IVcjg4ukvz/JGesr9Yi57BExL6o7Sm8d66N4w=",
-   "pom": "sha256-nc2t1zV686B4XaNDWE3aKcyE5tVbCZSBNBEIniI58pM="
-  },
-  "org/springframework/pulsar#spring-pulsar-bom/1.2.9": {
-   "module": "sha256-mhxkfqHgQx4PsCAH6eeIRQDu4BYULLV9wr4yAm77vNo=",
-   "pom": "sha256-m2hxWVLSJeM8AWcKqNm6h6DV/XhNR2JhmA6Xlon4Ttg="
+  "org/springframework/pulsar#spring-pulsar-bom/1.2.13": {
+   "module": "sha256-bc7UmAo2uivkLfjEhjuY0a1/ZnImZSwSr+ikXr39nRA=",
+   "pom": "sha256-uVCz34oFLCQcvk1CssEi8NvnlUBuDapzN+dpm0AlMN0="
   },
   "org/springframework/restdocs#spring-restdocs-bom/3.0.5": {
    "pom": "sha256-y4kMwy7q5YyVFx9BkVjDG3nN2CCNOnYCgYEK+zFc+4E="
   },
-  "org/springframework/security#spring-security-bom/5.8.16": {
-   "module": "sha256-eRpwg4XuOGguCJQeRFffivCdxuZWxUVhF91pH9DvNW4=",
-   "pom": "sha256-kcopmCCxmXYQcGDwwsagsPRftd8MuZOvC31Opd4x6hY="
-  },
-  "org/springframework/security#spring-security-bom/6.5.3": {
-   "module": "sha256-CZe8Clr1QovAY0cC5oByRQmlG98dSWNvMXdHeUHkLbQ=",
-   "pom": "sha256-YA1yx9qOb3aR5AmxJ4Z6FlEOe0iQFF2EnGrVIgKLTd4="
-  },
-  "org/springframework/security#spring-security-bom/6.5.5": {
-   "module": "sha256-ZrAeM78faQSU5+fzPFfBCdqS2rlpCRRzbZuTaKiQIPM=",
-   "pom": "sha256-yncaXa0TnNEl9aUdJhQyyhlXNsMLId6yyZqMG28vJSc="
-  },
-  "org/springframework/security#spring-security-config/6.5.5": {
-   "jar": "sha256-2ISIfE0RBmJOlyTbGZ2KvfTDuUZ4NZ1dbqwS9psNrqI=",
-   "module": "sha256-mxKSOK182QqfrRycQrNRpjV8NsQDDCGV3Nq3f9kPfRU=",
-   "pom": "sha256-Gtg6dFq6bNFf2WdvqKSZIpS5qAxnyY1+1bJAev317bU="
-  },
-  "org/springframework/security#spring-security-core/6.5.5": {
-   "jar": "sha256-IuAkdfswTlL6DxGF0SeF/Xqi/pB6pgsNd7J/nEVdop4=",
-   "module": "sha256-pJy08kpjNgYG5vB14CoTYNJkF41WpuyhP5smfWvNYaY=",
-   "pom": "sha256-8fREZPYT3BMmgh8ohRppFQ4PzQXezznL2yYWgW4GzPY="
-  },
-  "org/springframework/security#spring-security-crypto/6.5.5": {
-   "jar": "sha256-yWklD/zry/oYWG7CFh5PEG1M0RJfEamy6Bn5birv8cE=",
-   "module": "sha256-tZY+3eOZqKXQhdGjYPLIPV5X+pdl69LUMagwmf2NqN4=",
-   "pom": "sha256-XDsVbrjPHYL1ykVdLD2iNYwBTMH8cLMsoK1llxdFpt8="
-  },
-  "org/springframework/security#spring-security-oauth2-client/6.5.5": {
-   "jar": "sha256-28Z8PZSyr7orO2TrrnvOo12FBBZc8jSRtvR5lOD6pbw=",
-   "module": "sha256-RuVVLRpZZ8NQVXsUT0rmQ3r4pEd7bRUqDT9dDtL1Ono=",
-   "pom": "sha256-rclANDP1cRYMf6yvPSyya0oT/LSEH3IvESox0Qs7haY="
-  },
-  "org/springframework/security#spring-security-oauth2-core/6.5.5": {
-   "jar": "sha256-aTcXGKFbwlkay8FZo0znqxgTYcS8YeDM4xuBBNCkGyY=",
-   "module": "sha256-C8XB0/j397N5xGIgDmBc52P15e8m0fUrdwEp0nda9CI=",
-   "pom": "sha256-lYlEfcU0LV/7qgLHfp+BybRQX3fmHyqlO42X6mtSmWg="
-  },
-  "org/springframework/security#spring-security-oauth2-jose/6.5.5": {
-   "jar": "sha256-qljGubLe/Lr7/v8j4knsgucl36gfyGOFrZ2B/uPgsIA=",
-   "module": "sha256-1FhvMsPRxId5CCLMnVM1zctFY2v4F595qhmtqo7MmV8=",
-   "pom": "sha256-zu0p9cJ9SbDSktx7mMSA26XkYnWjLJhzRPZe3zEhtTU="
-  },
-  "org/springframework/security#spring-security-saml2-service-provider/6.5.5": {
-   "jar": "sha256-XX3T0hTX5LRk0l9HV38PgAyo1GDYczsspRI0BQXp4SY=",
-   "module": "sha256-FTVrDsFnWfyFpntrFgMhywwnTuyyZe2uQ3JSL0i9SDU=",
-   "pom": "sha256-8FgTEQuzbdIFxGP8fF3A8g4bLlnfIMYMDo17ra9nSlw="
-  },
-  "org/springframework/security#spring-security-web/6.5.5": {
-   "jar": "sha256-urfPCSH6uni5LEj/0/dMiN4b67ZY5KznDctQ8VoofYw=",
-   "module": "sha256-MlW1yWviAqBL9MfT/1FLIYmUE2eAO56TvNwwy7+lqdQ=",
-   "pom": "sha256-gtCT+rEs4ld7GBuOj+p1NBw8AYp5SY10d+YYqazje/I="
-  },
-  "org/springframework/session#spring-session-bom/3.5.2": {
-   "module": "sha256-1CEGGhka+Ep0ns15LKgc0nV2ttH6jLM/ROp1j9tMaXE=",
-   "pom": "sha256-bPR+0WNiCf/y+V5FySopPNZ0AbKT0lapgNT4nNnODfY="
-  },
-  "org/springframework/session#spring-session-core/3.5.2": {
-   "jar": "sha256-y3u+193DB9UMCUdX4vF3aYLNWVqm05DO8ty2V7wqACo=",
-   "module": "sha256-tOgvDuoIa5qpLD02b7a8TOHdp5TG7GoDnQk9XYHpJiQ=",
-   "pom": "sha256-kYryRIBpKdozEvI9admzYEaFY5y9RLfFma+K+n95eck="
-  },
-  "org/springframework/ws#spring-ws-bom/4.1.1": {
-   "pom": "sha256-G7arwxEWNdrzesmXSEKCwxFyp/3qfZCCSWzIZn4sEWo="
+  "org/springframework/security#spring-security-bom/6.5.7": {
+   "module": "sha256-H137H8PzPUMhnHLL5XL1m35drwM+/57lOHyeF/IqZZA=",
+   "pom": "sha256-IRUCzNfOFqp2mn6bWIR8NV/9HW/886wWD02QF+uXLxo="
+  },
+  "org/springframework/security#spring-security-config/6.5.7": {
+   "jar": "sha256-bvXiMFSGLkyD+UPWwji8vmBupHRmL6OvqbnjsoeIIAo=",
+   "module": "sha256-lzEa+KTLacsK+yIop0KKp6hpPc5Eq/fRrSFWE79Jo2s=",
+   "pom": "sha256-coU3YPN8+1N6JdBbU0DBZ622PmZoJjiAGvx4VSgyFss="
+  },
+  "org/springframework/security#spring-security-core/6.5.6": {
+   "jar": "sha256-3m4cc8E+BuzjgmRRnYfzT95dRWirdluf1ZXf55EI9dI=",
+   "module": "sha256-PIW16ACymqOdKqwazXQklNd8/ePWmVS/7M9yZJqm8p8=",
+   "pom": "sha256-Tx+VtoxGAOsZHQWmiQV02c5IUl5OkW1lKPTWRGI+x6Q="
+  },
+  "org/springframework/security#spring-security-core/6.5.7": {
+   "jar": "sha256-30TykgPTKfI/8WbyAyYa2C6tqborzmp7mnusElpCTQo=",
+   "module": "sha256-g9iL+mV+KXrUXCLqGmiafrOrijiEUKTiLcTt/oz7kFo=",
+   "pom": "sha256-c/aUPVydbbU9BBcLh40YbbFXO93w4UgVVz6VDxJMh9I="
+  },
+  "org/springframework/security#spring-security-crypto/6.5.7": {
+   "jar": "sha256-/zl+gXWHvr9w+ukk441IkvnbEclm9YzlM+K7j7fVGdo=",
+   "module": "sha256-n1TfXLZqu+1ItuSdbDpDhk9MamOnaemO8Em1/o7i/Gc=",
+   "pom": "sha256-yCUVr7RzYmQEerKlV5mTbvL2Ut9Bm6me6IFFcv7UM5E="
+  },
+  "org/springframework/security#spring-security-oauth2-client/6.5.7": {
+   "jar": "sha256-gEvakmThQNGYbf6fvgPK84NcyjbOVTZn8vnjo+KDjaA=",
+   "module": "sha256-3Oh0SE56YFZp6P8WuKHEAtthiVJ91sterU0niun4UlY=",
+   "pom": "sha256-p88LOYRiBZ0jPJqEao8uGAqeMZsfLioTwpyDR1+s8Jg="
+  },
+  "org/springframework/security#spring-security-oauth2-core/6.5.7": {
+   "jar": "sha256-OAuNKH2oT6LZljCXs3hyHZH1ElAeeNT+PpOsHBZdqKg=",
+   "module": "sha256-yw85w12Heec9ZbaZcZlpCddUZi89dY36W/oK55+l/gE=",
+   "pom": "sha256-azUu4BT0ymThBHwkdJDiClwbKODG4uzTiWgQ4iVdkDM="
+  },
+  "org/springframework/security#spring-security-oauth2-jose/6.5.7": {
+   "jar": "sha256-Y/nZdx6uC/vqBfTyt4u4gIxGd8kDb8FhnxqmEm+4H6E=",
+   "module": "sha256-dS23gBez4PtViMXj+EFsCIqoQL2eQeS1MRqXNF4OURc=",
+   "pom": "sha256-ARdM1j/s0+9dyguWbnu/U8iX1I8rvw99RISWDNAfx8M="
+  },
+  "org/springframework/security#spring-security-saml2-service-provider/6.5.6": {
+   "jar": "sha256-8cSk0TmHGgGqFCgAJwS9gshnuhk9EP75zsjwmTyDbkY=",
+   "module": "sha256-TxvWUM7cGpsEUhHZe7CQI/B3qpnQaZYezQeLfaDtnIU=",
+   "pom": "sha256-mB2rtFaeAVtbiIrv2XPrYBuvLUrdKHDcp40ZoDhMS0E="
+  },
+  "org/springframework/security#spring-security-saml2-service-provider/6.5.7": {
+   "jar": "sha256-NMuuEQ2lWVs6EldTWvCyTJ0DKXVR28mdDNzlRb2HNtI=",
+   "module": "sha256-yzDj1escxuxxkvSL8d4869FxmErb+Hy5Soy+TiO6GM0=",
+   "pom": "sha256-v+AryIXn1BFS8Au6uHphG46kasDpaY2e8ufbisBNn64="
+  },
+  "org/springframework/security#spring-security-web/6.5.7": {
+   "jar": "sha256-E4TwexUN5/WIPpCDjSVusB61SyMIKJbszf5dAsUbv98=",
+   "module": "sha256-HHzDjaUTbbypGvKrM2/5cyZ2grUEeku1Xw4ZITuXx38=",
+   "pom": "sha256-Fp8BpbKcDe0BeeCuBejzX7ele6B3K2QeY2d77jcafcA="
+  },
+  "org/springframework/session#spring-session-bom/3.5.4": {
+   "module": "sha256-8K8vtRToQlIIbf0hKfJevHJbNaBnxhjPZylFpg9ljdU=",
+   "pom": "sha256-6xUKLWxUZej6HQ8VlHQvmHVpw6BhaqfMknFTxNus5F4="
+  },
+  "org/springframework/session#spring-session-core/3.5.4": {
+   "jar": "sha256-Zxl6fy/aMMLwQSUb5UsOfMvsDb+hKU3a3kJixiM8/4I=",
+   "module": "sha256-JR8n8+xhtmJ1tmE/H3P+H/fQY9yH0X0XYMUWHBIoAt4=",
+   "pom": "sha256-jZyxwi8tDn5tsF4gnIOMsl4iF3HAvK2xhdFWFOXbOtw="
+  },
+  "org/springframework/ws#spring-ws-bom/4.1.2": {
+   "pom": "sha256-V4M1nGJMCVxUfLnMobMUaizyPQe5+JPdHBrT3Bnq0/A="
+  },
+  "org/telegram#Bots/6.9.7.1": {
+   "pom": "sha256-VG8cqk9LdPmjs8ni/5ix9X2uf3vWPln7laf2eVJF/eU="
+  },
+  "org/telegram#telegrambots-meta/6.9.7.1": {
+   "jar": "sha256-aof0ofPeT9U3GsacU3HspfYwdjAcpSsDZ4Uk1uacGaI=",
+   "pom": "sha256-O14/rxoqGOF9lqv0U0YP3NZ0wzll9u0gG0iEtmFmk5w="
+  },
+  "org/telegram#telegrambots/6.9.7.1": {
+   "jar": "sha256-v8yh9rLEoNTg/YUoj3y9qUg68kFeZtHbacJmHDX/UR8=",
+   "pom": "sha256-fftfinQkB6hvrZXwM6zdAp4DIRgHAyB3bScXmTlXMAY="
   },
   "org/testcontainers#testcontainers-bom/1.20.6": {
    "pom": "sha256-OKLdmRxz50sJmGQoOqiJ2MNk1pUcrgB4l6vLe+t0APE="
@@ -2634,39 +2791,53 @@
   "org/testcontainers#testcontainers-bom/1.21.3": {
    "pom": "sha256-LOcXIm0dZ7Wx35cH7ZgCKjZqyJLZ5JbF8Bc/GreKCWU="
   },
-  "org/thymeleaf#thymeleaf-lib/3.1.3.RELEASE": {
-   "pom": "sha256-+UdIWb85tid8foaXGj9qfLtu8Jos9r6/D1XO8/GUgtw="
+  "org/testcontainers#testcontainers-bom/1.21.4": {
+   "pom": "sha256-EXPBeX/MM6edvj/raXQLPFOAPNLkYB6oCZdL2eHZ1D4="
+  },
+  "org/verapdf#core/1.28.2": {
+   "jar": "sha256-hHsNWsnv+nbTENuS37jhGmfJT3AnH1SXH8vHWjWKvwE=",
+   "pom": "sha256-E2UJcFzRbZjVjKoPotfmIWArLKh1vNGXwk+OfuVWNg4="
+  },
+  "org/verapdf#feature-reporting/1.28.2": {
+   "jar": "sha256-sRYBwWRPwGrAkZBjK3/BcpRqcHtV6XasvoBKJauFAL4=",
+   "pom": "sha256-T5IpSDfCb4JvCNro90AlwDpdl1rZ3pPTSP9Hmf5rZrk="
+  },
+  "org/verapdf#metadata-fixer/1.28.2": {
+   "jar": "sha256-egBdsypXgeo0UCwMTZmusPl6dCx9b9gHVv0Q6KmHhi8=",
+   "pom": "sha256-j35po9NP7bgSgrFYIWwsacwbG7aEcRNEp0CYd5gpwnA="
+  },
+  "org/verapdf#parser/1.28.2": {
+   "jar": "sha256-tR05OUstJPHgMDoM/7r/wjhgTUu2AQ6pCoUVC0omWfY=",
+   "pom": "sha256-H2Q3DlLAj+VFrgurlE4fOF8RI6CZgDhImz9amoXs6EI="
   },
-  "org/thymeleaf#thymeleaf-parent/3.1.3.RELEASE": {
-   "pom": "sha256-rXcDS/nWNQDMQeZ4PMJ4M5ay8m51odOjKXfg137CvVA="
+  "org/verapdf#pdf-model/1.28.2": {
+   "jar": "sha256-f0aVcB+u+qnv06OSZfACDcYi7bxm1SjpYRjDksA+xNI=",
+   "pom": "sha256-7GYQ+rZxltgIkTLOX9Ojo0HH20FX2nOvP/Mg9bmWX4I="
   },
-  "org/thymeleaf#thymeleaf-spring5/3.1.3.RELEASE": {
-   "jar": "sha256-HrSl+/OENUqgiCirTVq/pq7sL2D9Rt7VDSwJKENzM1g=",
-   "pom": "sha256-d+SsUHopKYh9s+YnjONTkpZ811xFK7Mrryvcc66i/nM="
+  "org/verapdf#validation-model/1.28.2": {
+   "jar": "sha256-jViRk5qDAqm1sbR5H7YzKK1e21FyiGbpNb+Js8b0ad8=",
+   "pom": "sha256-48m5JfehiIwW+ACkt2XheS45jmFMPDrdnyWT4FuTOEM="
   },
-  "org/thymeleaf#thymeleaf-spring6/3.1.3.RELEASE": {
-   "jar": "sha256-ecfwiXAIgx6c+HMVyMpFLl6pXTLL8EZI3BH55rrQpQ4=",
-   "pom": "sha256-5LGKFfElcH8Fxa8+gx1Kf5zXTKLwAPooX3SiSZlwmCc="
+  "org/verapdf#validation/1.28.2": {
+   "pom": "sha256-17c9NS6OQGV+IBsj4xTWr2ZO2/OFejeYvPWuToOu53w="
   },
-  "org/thymeleaf#thymeleaf/3.1.3.RELEASE": {
-   "jar": "sha256-Fl7xbNcQIMTVcud9c897r/1DHz8+jB2EtBDeI9x5+Sw=",
-   "pom": "sha256-7JfKeJ3rAW3QnoxBOer0Nvmo2s8TBYMZFIVTKsasMcE="
+  "org/verapdf#verapdf-library/1.28.2": {
+   "pom": "sha256-fVqJM2vWfsDy1oPgSFldm7zucY2Xs8e9dXEYm+DjPFI="
   },
-  "org/thymeleaf/extras#thymeleaf-extras-springsecurity5/3.1.3.RELEASE": {
-   "jar": "sha256-SJrBXvvhBVllRPNtHBeNOqhmIbebu4+Z5Uqu7iAkljk=",
-   "pom": "sha256-tqsH7O66pD5/1a0DF7vEaeq8Uknk1tX6D0jaXJqpX9c="
+  "org/verapdf#verapdf-parent/1.28.2": {
+   "pom": "sha256-0m5hT2/qd6qTPpCdraUCdZdiilS+ZDF/j3fLsECU2Xo="
   },
-  "org/unbescape#unbescape/1.1.6.RELEASE": {
-   "jar": "sha256-WXz4fVsaTzhbnRzsl0t7SDq7PuhfxbP4tir45L7JXCw=",
-   "pom": "sha256-AgOVYrsyfVQcDwUHZ+kYmPo4l0eSZojMITvRG8dRJ9E="
+  "org/verapdf#verapdf-xmp-core/1.28.2": {
+   "jar": "sha256-57gnGF8EgMwaQ0dSLq6lGoJuAXdonWI7OWRqAu36tCE=",
+   "pom": "sha256-X2g97SHaUG2OmQ5guI/+pAzJQYfUQL26MUaG5hND4TA="
   },
-  "org/webjars#swagger-ui/5.28.1": {
-   "jar": "sha256-NDF/1XdBPKPEF72pEek2/lfbCmhcJqL5hxZoIJ4RF2c=",
-   "pom": "sha256-qE9omcLf7mC5tp6P0qFaPc5FYB2OxWjCqoM2Y098W2k="
+  "org/webjars#swagger-ui/5.31.0": {
+   "jar": "sha256-/xtYb1PugJV6xdqxhdjIrC+1+pUYIRVigET1SeusNzM=",
+   "pom": "sha256-M3QQLRwcCc/5czC06ByDneKEkGxcNaFHdAwNUGUcU9M="
   },
-  "org/webjars#webjars-locator-lite/1.1.0": {
-   "jar": "sha256-/Tbi0U/AgPeNFOHsaCDzskaY+IoGLMH1ksnrWbE5P80=",
-   "pom": "sha256-yG/RQXp8lvK5zV6/hzHiqWNInSbJoSKeeBEStNAHElc="
+  "org/webjars#webjars-locator-lite/1.1.2": {
+   "jar": "sha256-R1WEdYONZLJKZHgWSlS4BNsYp+e7GZqfYyuivw0w2uM=",
+   "pom": "sha256-ykh0hXXO4i79ed/O2B2+A5IS43p/tbJ6pb/dFyxTlT0="
   },
   "org/xmlunit#xmlunit-core/2.10.4": {
    "jar": "sha256-II4M7oKu3ZGDk35LmuRLg4hBefckpwa+9XlUd6z8ypE=",
diff --git a/pkgs/by-name/st/stirling-pdf/package.nix b/pkgs/by-name/st/stirling-pdf/package.nix
index a3a121615aab..4c685507cbdc 100644
--- a/pkgs/by-name/st/stirling-pdf/package.nix
+++ b/pkgs/by-name/st/stirling-pdf/package.nix
@@ -12,13 +12,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "stirling-pdf";
-  version = "1.5.0";
+  version = "2.5.3";
 
   src = fetchFromGitHub {
     owner = "Stirling-Tools";
     repo = "Stirling-PDF";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IgzBWIYK3ps0WxBMkJK/vEyvgpEv3NurbNhaTwz25Bc=";
+    hash = "sha256-c49Z+oQF4+Gjh5i+tGWKoKBc1L+0w6JEImbiuMmy6+I=";
   };
 
   patches = [
