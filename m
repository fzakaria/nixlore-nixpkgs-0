From: "David Moody" <david.moody@scot.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextflow: 26.10.5 -> 26.10.7
Date: Wed, 09 Dec 2026 03:01:42 +0000
Message-ID: <599678.patch.a3acc97f700e@nixpkgs.nixlore.dev>
In-Reply-To: <599678@nixpkgs.nixlore.dev>
References: <599678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599678/commits/a3acc97f700e09a6e157b186202ecef23bfb06cd
X-GitHub-Login: David-Moody
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nextflow/deps.json   | 82 +++++++++++++++++-----------
 pkgs/by-name/ne/nextflow/package.nix |  7 +--
 2 files changed, 54 insertions(+), 35 deletions(-)

diff --git a/pkgs/by-name/ne/nextflow/deps.json b/pkgs/by-name/ne/nextflow/deps.json
index f10873fb8954..89439b07ae0a 100644
--- a/pkgs/by-name/ne/nextflow/deps.json
+++ b/pkgs/by-name/ne/nextflow/deps.json
@@ -282,6 +282,9 @@
   "com/fasterxml#oss-parent/75": {
    "pom": "sha256-/LvxwYyQR+aRfThPIGTiG0Klj8hfsFI6ni4BXv98YZ0="
   },
+  "com/fasterxml#oss-parent/79": {
+   "pom": "sha256-kga33Wf7E4A2V2w9/KlHoqjz4sTS2cHy0d6lGbOk2uE="
+  },
   "com/fasterxml/jackson#jackson-base/2.18.11": {
    "pom": "sha256-8Ns5BgSxVTXkK5VA3CpOdJEqTKc8Sy3+iLjmskrxi/s="
   },
@@ -294,12 +297,12 @@
   "com/fasterxml/jackson#jackson-base/2.19.2": {
    "pom": "sha256-/779Z5U5lKd12QJsscFvkrqB0cHBMX7oorma4AnSYUM="
   },
-  "com/fasterxml/jackson#jackson-base/2.21.5": {
-   "pom": "sha256-T04r6gD/5XX17AVMB6T7w0wZVdhjXAGj6IATvyxx3v8="
-  },
   "com/fasterxml/jackson#jackson-base/2.21.7": {
    "pom": "sha256-rPEmWiQNJ/WPs4/YtrKlf1A2v2+EdOCNoutibyk2f0w="
   },
+  "com/fasterxml/jackson#jackson-base/2.22.4": {
+   "pom": "sha256-UbXMV9949QpDIQ5XcHX2g5njHd5xUEVeF50knmN1gqE="
+  },
   "com/fasterxml/jackson#jackson-bom/2.18.11": {
    "pom": "sha256-PZKWQ7hSxGMJCjWXxj0E/LiNm8DyLFoMeBrmJLSd60A="
   },
@@ -321,6 +324,9 @@
   "com/fasterxml/jackson#jackson-bom/2.21.7": {
    "pom": "sha256-7PZF55OQvq5hTo+D5CvT6RoWaDHDej54PzfmfkGTlJU="
   },
+  "com/fasterxml/jackson#jackson-bom/2.22.4": {
+   "pom": "sha256-o8AGiKe/jhKEURN7aPkNkTeVejcnVgg9dFVaRyQdFjY="
+  },
   "com/fasterxml/jackson#jackson-parent/2.18.1": {
    "pom": "sha256-0IIvrBoCJoRLitRFySDEmk9hkWnQmxAQp9/u0ZkQmYw="
   },
@@ -336,20 +342,24 @@
   "com/fasterxml/jackson#jackson-parent/2.21": {
    "pom": "sha256-OFHfYn+utGiHuVYQRjC3Sou7X33iLpdM8VmC4g4Dc94="
   },
+  "com/fasterxml/jackson#jackson-parent/2.22": {
+   "pom": "sha256-fUWn77ad8ge+18xUuHoLsBLxCVLAlVcKJztJSF2g0Sk="
+  },
   "com/fasterxml/jackson/core#jackson-annotations/2.18.11": {
    "jar": "sha256-nqsNNtqYFkU5JCfu3LCH4TvlQkiON/k1cj3AvlDRilM=",
    "module": "sha256-o9Y7ODmc5xY3MYhs4xXyoJKepuMOXKC3E1UBwe5amFY=",
    "pom": "sha256-blizY96OpyGM6YDO0Boe8fcLA67iHA21ygLZ0SsMby0="
   },
-  "com/fasterxml/jackson/core#jackson-annotations/2.19.2": {
-   "module": "sha256-MZtf0wd2wFk8yNxajX4ITkuQcJpDUGQYQqu9WfyByBU=",
-   "pom": "sha256-SVAWGuCtZsaze8Ku0S0hxleeF3ltv86Yixm40MIjpck="
-  },
   "com/fasterxml/jackson/core#jackson-annotations/2.21": {
    "jar": "sha256-U8oIX0oVD3A/SeGqvZNb0DtD4eo9VdE1Q4KSryLO9Ws=",
    "module": "sha256-yuj/7OwzKLbsuxOOJ0IY8v4cdymg6CTaVZJogQCVrUQ=",
    "pom": "sha256-ccrFOSFR4qUozJoJF58KM0F58FxS+OWWz1jd8Suyfys="
   },
+  "com/fasterxml/jackson/core#jackson-annotations/2.22": {
+   "jar": "sha256-Id21mIB9OlGodnBOuXnZKW4cam9Hqxgm/4jG1qEnotA=",
+   "module": "sha256-PSJwREjpjf1XjF31ZG3QqYrsBAgLCKMkXPi+uKJdy10=",
+   "pom": "sha256-OMO6UqDq3j4+rMWxNJnVbhA4zLrY7Eu3lCbcIUMrRtA="
+  },
   "com/fasterxml/jackson/core#jackson-core/2.18.11": {
    "jar": "sha256-gl+nLfueL4pkIyLxOQ26wiww0V69bcazdyFYgh7hJOs=",
    "module": "sha256-kyBm/WB6m6QLeTCYZrHhq7KpiIdHKoY4lCyX2AW+SA0=",
@@ -359,29 +369,31 @@
    "module": "sha256-ynjGBDZ2f8w2zhRrd05PUKnLn2MtExcsRLrojgwDz6I=",
    "pom": "sha256-4GWwA50h9N/ORr1DEEx9dtWFa9cy4qqGDMWkonDtct4="
   },
-  "com/fasterxml/jackson/core#jackson-core/2.21.5": {
-   "module": "sha256-3hE/RTHe9Q/rEr4E5wdKj3b18+8pDPiGuQCGpOJ0Uw8=",
-   "pom": "sha256-N2IPWbeJFti+VjAcczhNFdVFwOIXQxvG0Seo2IDfQH0="
-  },
   "com/fasterxml/jackson/core#jackson-core/2.21.7": {
    "jar": "sha256-jFYjuY8y1ffhKH/2HtUOCKt7ETgemR//iTJ/qrukImE=",
    "module": "sha256-FYTi1Gs9V0VKM13HxgFigoNuXh9YuPoU8oewmON8WW0=",
    "pom": "sha256-cCM8V6B2+tsvOvHKJWR9xlEW2ME132w8t5yVolYOr84="
   },
+  "com/fasterxml/jackson/core#jackson-core/2.22.4": {
+   "jar": "sha256-LTDDdc3eqWV6Hh75dUeiaUtmOzVfrLTeU6CXeCsxLRo=",
+   "module": "sha256-9IozAFtJUPkK8K7XNcKcnn5D354qTWSdt6LcLpDOlvU=",
+   "pom": "sha256-NxtoWbWMP8HAgj/mbh5tarJRupmyb33OiDu7fEOQbCE="
+  },
   "com/fasterxml/jackson/core#jackson-databind/2.18.11": {
    "jar": "sha256-B1rZSnbD7fg+GXLcJvR2Nh62udDiYNk/wREFUJvHnKs=",
    "module": "sha256-jq89hctbWS1jgoJItdB1L0hb0j8TByMOSVph7NR9tX8=",
    "pom": "sha256-K6k/VP7f8IXCJmLKkZSd2KeBAy394tFHjf5C+4Ejwcg="
   },
-  "com/fasterxml/jackson/core#jackson-databind/2.21.5": {
-   "module": "sha256-kg4qAhGjH1TS5+Tv/cWA0Cw0Eqb+/bYyqAVOYMR1g4E=",
-   "pom": "sha256-cu7sNq3UbNfRhf7YkmXNuXp/wFzzQTzipZRA7+GCOhI="
-  },
   "com/fasterxml/jackson/core#jackson-databind/2.21.7": {
    "jar": "sha256-EpDCeV6T6KaGGmxNn/DYRNMvXqF4Niyych7fVWHoKLE=",
    "module": "sha256-Wx2H6ZTT7lqFMhsdnLRPf/oyr0AGJgvRLSMoWVOdocQ=",
    "pom": "sha256-MZETCjy3vi8fBdTmh2XiOhiA23GaI+42ihSosEd/e7U="
   },
+  "com/fasterxml/jackson/core#jackson-databind/2.22.4": {
+   "jar": "sha256-1Mv4lHCH8wWGmCaAGROr3FBzWh+rIHShmT57xnypdKM=",
+   "module": "sha256-/fYppFUne4aWoOeVM9mVMb6n9fXtr2yrOGRmCLjLucM=",
+   "pom": "sha256-gYZ8PJnA4BTRM1VPLTDNrXjsWM8bVghwiCBOHl6zS6o="
+  },
   "com/fasterxml/jackson/dataformat#jackson-dataformat-yaml/2.18.3": {
    "module": "sha256-v2AjrStgVyCsbaJ6K16Y7bGjJs0L9jfDpAtiH+jgk80=",
    "pom": "sha256-a056nStXQq6hOMFcDJ3gRjLxotjebnYe3vizYJK0hko="
@@ -413,27 +425,28 @@
    "module": "sha256-Jd8o9WC1kI6hAYUATV/Bkyk0hHBj5mcpJID2dbOx7eQ=",
    "pom": "sha256-FivnrZea9eDHOc1+0BiJ+Br0ggDJ+RJ5lqElrFGzSkc="
   },
-  "com/fasterxml/jackson/datatype#jackson-datatype-jsr310/2.21.5": {
-   "module": "sha256-sHkfYRkFFK8zZmAKR0DEmpI6w8fiPchZC9w11wwV5Kw=",
-   "pom": "sha256-jFvmbIvyBblO0PRTTZKlmG/oig/TrtEhJmVXMBAN/xo="
-  },
   "com/fasterxml/jackson/datatype#jackson-datatype-jsr310/2.21.7": {
    "jar": "sha256-WYm5N/CqW2QH56BhB3yb/KwFkNwKMuVLL6xqPi1J6BI=",
    "module": "sha256-aPIaDbOk86pso58hn171Bo8Rh/cwmXS2ChCqJgG1xp0=",
    "pom": "sha256-xnxo6F4PG1WD2Y0BH2vFQmMkURV/RXRsDxZgPr7OUOA="
   },
+  "com/fasterxml/jackson/datatype#jackson-datatype-jsr310/2.22.4": {
+   "jar": "sha256-7JYWl8vWMZNbb7b2c0BoYcdSQ1Iftn/sELWfFBKsUPc=",
+   "module": "sha256-crfdoP4lDQIsneRW/CYEfzZWsn8xy5rtpdOrGMl8If8=",
+   "pom": "sha256-JqECkJlb26U7hkoFih7BfrUUXaiNZPs3P9iN6bNEMJ4="
+  },
   "com/fasterxml/jackson/module#jackson-modules-java8/2.18.11": {
    "pom": "sha256-9zFyY1fdCGw7EFax/8QoqDCwanKbGQxwrpSJswEiZHs="
   },
   "com/fasterxml/jackson/module#jackson-modules-java8/2.18.2": {
    "pom": "sha256-s6z7kQ0CPpOkGZr8zeH/nsX6sMVQ3E+WilBXEXrLCzY="
   },
-  "com/fasterxml/jackson/module#jackson-modules-java8/2.21.5": {
-   "pom": "sha256-OBg4tfHp+pnIJ1ar68DM0gvH2TdQEXzp0WxKdQ4eZsU="
-  },
   "com/fasterxml/jackson/module#jackson-modules-java8/2.21.7": {
    "pom": "sha256-OwXo7nIG9LnBC6VjVOTWvy+IZtbb46K2fw3p15CKDk0="
   },
+  "com/fasterxml/jackson/module#jackson-modules-java8/2.22.4": {
+   "pom": "sha256-IM3zM9IkqR5qS1SPj0UVeQ4078GcrcQfBhc/Udl6xw0="
+  },
   "com/fasterxml/woodstox#woodstox-core/7.1.1": {
    "jar": "sha256-ArnQIunUdwT/inqFmg2/07KIKoMR63/x4YD3YMzaJxI=",
    "pom": "sha256-r7XLRdQcH542dZCd5P7yQr3BzqRHagY0riD016VEM/8="
@@ -1714,8 +1727,8 @@
   "io/micrometer#micrometer-bom/1.15.0": {
    "pom": "sha256-H+qJzHE6YZj3tiIgvwnpgU5On5PkH+0+HFjs1L3BwYk="
   },
-  "io/micrometer#micrometer-bom/1.15.12": {
-   "pom": "sha256-X9XYquGf5sLqxLYqlmuDeXbcaBTvvhJueqWvrbMuUrE="
+  "io/micrometer#micrometer-bom/1.17.2": {
+   "pom": "sha256-NMV1NshRzENZEfNQVGfGXBK6GYeBAsi+aLV40YlIt6U="
   },
   "io/micronaut#micronaut-core-bom/4.9.7": {
    "module": "sha256-DJzJ8I/CAZ0TRU2dEIFAP882PCJ0qMaazT7rE5Pm3mE=",
@@ -2021,6 +2034,9 @@
   "io/netty#netty-bom/4.2.17.Final": {
    "pom": "sha256-CVGqNb3L9tvIevdaZ+mvQ8AWh+1XH3fC6RlUF8Ov6Wk="
   },
+  "io/netty#netty-bom/4.2.19.Final": {
+   "pom": "sha256-eM1BXc/c1VDXgcZMmgO3Psc9w0ymX7nlZ7a4Tk3+QaM="
+  },
   "io/netty#netty-bom/4.2.2.Final": {
    "pom": "sha256-Lu86Ht/SGuvTZ9lgvSNBhx7on3Bsksoa37lmT1QFJzs="
   },
@@ -2781,6 +2797,10 @@
    "module": "sha256-XSb0RAOSMm3SSDz0kBQ+6hSV1QlUWaC5ZRp7GzjiTr8=",
    "pom": "sha256-7S3MeFW9RgvMyTob8Mli5jtWb/fY8d7Q8fJZO6gYOq8="
   },
+  "org/junit#junit-bom/5.14.3": {
+   "module": "sha256-8lxAv6Usi3tCXVdqiPMQ9kMmFtYrpYkyA/on37yfAl4=",
+   "pom": "sha256-CKAoVuSHyTV/mynjh0X4roBYSBEectFarQNSM48WMuE="
+  },
   "org/mockito#mockito-bom/4.11.0": {
    "pom": "sha256-2FMadGyYj39o7V8YjN6pRQBq6pk+xd+eUk4NJ9YUkdo="
   },
@@ -3190,15 +3210,15 @@
    "module": "sha256-iSinUqWuCfBOppWJd8oF4nmsZHA3DMWSJGyCyOsN8jU=",
    "pom": "sha256-1sjYiyj0qDCM033YKg0gdi86EIXEtCD5h22UpDL6eCs="
   },
-  "releases/io/seqera#sched-api/0.113.0": {
-   "jar": "sha256-WCCfYVQkvZRseBXHq0kcVmD8fwNJuheMMMIBEO5wAEw=",
-   "module": "sha256-d0lwzer8/7b2Bcyd3vOpWiFo9faV0gPINJYWm44P2pI=",
-   "pom": "sha256-pEQrXQWGOxzFny+It2miMeL1hnqThtW45NM2b05bacY="
+  "releases/io/seqera#sched-api/0.119.0": {
+   "jar": "sha256-lv8ggy1uw9/QtJDWWX7CucGf0NXlivfcXyEuTjoXp9c=",
+   "module": "sha256-8EpcvYItFpkWK1Zg7Lte2twAvqZh4Rvc4iGewpSD6WI=",
+   "pom": "sha256-CRvWrLWE3QfabG+Zs59BYvDoiiWgDpkr640vaGpjoo0="
   },
-  "releases/io/seqera#sched-client/0.113.0": {
+  "releases/io/seqera#sched-client/0.119.0": {
    "jar": "sha256-hin05JAB1M5nvnEN7EjzMmkv3bncsttG0oTfDhUAYRs=",
-   "module": "sha256-H4mShmr68oStQvVeLbFZuuP7+fPvZNxQASJh3up76yo=",
-   "pom": "sha256-30egYkaDIM7rbQK2RjKzHwt2n5ZGS4hDeKfDQRGX8kQ="
+   "module": "sha256-Oc7TAb8mDME14B8iar6Imf5fZJN68tgP1qEA5IMnT8M=",
+   "pom": "sha256-VqxmKAYKBwzmxMR8kfr2Y+pJIT+o+Fhv/Drcio2iENQ="
   },
   "releases/io/seqera#wave-api/1.31.1": {
    "jar": "sha256-zzozc4pUXpNNCLMHUsbtqVSehp6lBrlo6EJXyACeQ/A=",
diff --git a/pkgs/by-name/ne/nextflow/package.nix b/pkgs/by-name/ne/nextflow/package.nix
index f47d97976ea8..585ced8ef04e 100644
--- a/pkgs/by-name/ne/nextflow/package.nix
+++ b/pkgs/by-name/ne/nextflow/package.nix
@@ -19,18 +19,17 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "nextflow";
-  version = "26.10.5";
+  version = "26.10.7";
 
   __structuredAttrs = true;
 
-  # Suggested as an improvement, but currently breaks nix-build -A nextflow.tests
-  # strictDeps = true;
+  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "nextflow-io";
     repo = "nextflow";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xpDp6SkZTUyDXwWEpMkdWhBMLsDbNtYEXdldqyTT7i8=";
+    hash = "sha256-5Grujc91Q5q2aU9xX0hxQt02d6h4auDq5GS+vEmxR4M=";
   };
 
   buildInputs = [
