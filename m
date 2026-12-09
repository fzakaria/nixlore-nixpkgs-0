From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eclipses.eclipse-rcp: 4.41 -> 4.42
Date: Wed, 09 Dec 2026 13:44:03 +0000
Message-ID: <599834.patch.7ecaa46456c9@nixpkgs.nixlore.dev>
In-Reply-To: <599834@nixpkgs.nixlore.dev>
References: <599834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599834/commits/7ecaa46456c9000de906a16044c7f071012d11a1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/eclipse/eclipses.json             | 50 +++++++++----------
 1 file changed, 25 insertions(+), 25 deletions(-)

diff --git a/pkgs/applications/editors/eclipse/eclipses.json b/pkgs/applications/editors/eclipse/eclipses.json
index a7639659bffb..c91db4b7d9ca 100644
--- a/pkgs/applications/editors/eclipse/eclipses.json
+++ b/pkgs/applications/editors/eclipse/eclipses.json
@@ -1,90 +1,90 @@
 {
   "platform_major": "4",
-  "platform_minor": "41",
-  "version": "4.41",
+  "platform_minor": "42",
+  "version": "4.42",
   "year": "2026",
-  "month": "09",
-  "buildmonth": "08",
-  "dayHourMinute": "281142",
+  "month": "12",
+  "buildmonth": "11",
+  "dayHourMinute": "252300",
   "eclipses": {
     "cpp": {
       "description": "Eclipse IDE for C/C++ Developers",
       "dropUrl": false,
       "hashes": {
-        "x86_64": "sha256-Uld5R0gZiyQl9z5slDKet1rwOVI1+3s0izohXrHzu8A=",
-        "aarch64": "sha256-h/I10IeYUQRHPuuwQrbSrNaRq5Py3m5xAF0lCFQv++s="
+        "x86_64": "sha256-RkE3iMnZ5VqTTw71XrfMcuyMfW5+QXUjfkD1JhhaS90=",
+        "aarch64": "sha256-GSvo3J4kVdUwkU+bvsipQyCJ+9dEMN8p4ozN9rxJ4d0="
       }
     },
     "dsl": {
       "description": "Eclipse IDE for Java and DSL Developers",
       "dropUrl": false,
       "hashes": {
-        "x86_64": "sha256-c7VkCQ35jI1+hzLrvQzxJKNVFlrVshSvRR3GLfBonqY=",
-        "aarch64": "sha256-698hj+jklZZiEVPZoFm7LB7H8EBfrxagvEEWQAg9uw8="
+        "x86_64": "sha256-xt8qX7jrw8z5Dr/C5ciAPZWbyEpn4UZUbdLp8Cqok3A=",
+        "aarch64": "sha256-1iwbQ6IeFwEXjUI5tR3QkfH8CWV8SwvRw8DZ/Lv71cw="
       }
     },
     "embedcpp": {
       "description": "Eclipse IDE for Embedded C/C++ Developers",
       "dropUrl": false,
       "hashes": {
-        "x86_64": "sha256-4S0emPMs12Ua7vRj/vZjC/VWDRyqk2gDw3kvr+g8GGc=",
-        "aarch64": "sha256-hDhcTqhUuHDePcQchOJ3uGxOCFYBIan5vuFLjZU4FtY="
+        "x86_64": "sha256-/5xHTrGxsIO1fq/EKRPaQOLauVAiAJKeTQrvoXWTgAc=",
+        "aarch64": "sha256-cNC/z/ljJc8lAmjf7QfT5oCgr/NhwVirTXj2ClHSsFA="
       }
     },
     "modeling": {
       "description": "Eclipse Modeling Tools",
       "dropUrl": false,
       "hashes": {
-        "x86_64": "sha256-Fq9po58S0MMxs9evTZQL8cPPqHnesxJ7b0DIc/bC7Aw=",
-        "aarch64": "sha256-bqzq9kXhSp0hGsxsbe7+jfoo6K057pREx2vRo/INhT4="
+        "x86_64": "sha256-iIQVI1urz62jD5jXHvF1DmDyCC63UtuQ/2qesTWs9bM=",
+        "aarch64": "sha256-P5g5cTtOzcxzGXZWcaw7Fl1/e0Q8QQ7S0e/rXAdZEkg="
       }
     },
     "platform": {
       "description": "Eclipse Platform ${year}-${month}",
       "dropUrl": true,
       "hashes": {
-        "x86_64": "sha256-p1Ik19qKj9llJ4l/156jMq1J72gqxKSjqWdCuQc3/L8=",
-        "aarch64": "sha256-MbFhg7cS4dkwxxa+GWXM0itctDAlZ/I0wnMsQU7kMcQ="
+        "x86_64": "sha256-212XU2TUCAAVLf0yBNubZY/EVUDdzIrg5A6CCzQykFc=",
+        "aarch64": "sha256-0cNHZbVFbdLLHuQhSvzVWqwcbxDGoUob9YCD2+zYZco="
       }
     },
     "SDK": {
       "description": "Eclipse ${year}-${month} Classic",
       "dropUrl": true,
       "hashes": {
-        "x86_64": "sha256-W7bKI+f5VIb8r0wfAdZqJC2aOn1kzT1XL9ZeA3abLHw=",
-        "aarch64": "sha256-2D5r5aSZ3irVWkEX9JFw9WORzx3rULOAeJXvSMjElaY="
+        "x86_64": "sha256-4imHHY96JQbp+VJ3VVeyU7ZJjfB+g22i14Jp3HDBwDE=",
+        "aarch64": "sha256-Hg8oHLFU5TPxhynp7PAysdfTTEml5ssx8iB28/tmeC8="
       }
     },
     "java": {
       "description": "Eclipse IDE for Java Developers",
       "dropUrl": false,
       "hashes": {
-        "x86_64": "sha256-GoNtztzDU1Z/Fklk7LJRvwR3z/sm3sHMSbz27BLYLso=",
-        "aarch64": "sha256-N/i/+Rzirzi7aRqwYI4RhK9Iy0itBNorsJqVaLqQX40="
+        "x86_64": "sha256-lcZJ2GoxbzX/Nl7oaU2qahcvx6wzy7/NoWsUZYgWhhU=",
+        "aarch64": "sha256-MirArZEzTY9oGEOjMUKudO25bwB66r+r/jLqq7YBoMw="
       }
     },
     "jee": {
       "description": "Eclipse IDE for Enterprise Java and Web Developers",
       "dropUrl": false,
       "hashes": {
-        "x86_64": "sha256-2xKe8fk4HpT1QkSSE16GQGpiChrGwEx0Q0zW1if3KHo=",
-        "aarch64": "sha256-zvLiqfB1nctV+9elVJ6+Y6WHI+jxo4GUlpYbsDHQqaE="
+        "x86_64": "sha256-Iotwxgdbg//oZH0vaqO9NHiDRhTFvlRxygNx7uqxvLQ=",
+        "aarch64": "sha256-wFRVWCujY0zkQTCjNiBpU/rqzaRCwVK53aksvlrPs/o="
       }
     },
     "committers": {
       "description": "Eclipse IDE for Eclipse Committers and Eclipse Platform Plugin Developers",
       "dropUrl": false,
       "hashes": {
-        "x86_64": "sha256-RhYMb5oA+BnnFXwoyhmaIDHQyHWQFfCwdylpqINz1sI=",
-        "aarch64": "sha256-RokgSN8jE12A+6T3A8U2I/lLqI/35Crdq+nXEzvHSGw="
+        "x86_64": "sha256-NbZ8kmRoz7xnvsFRMr90RvRYP/H02DuCYwJUmMMo5tw=",
+        "aarch64": "sha256-FK/Aco0xFfE7ugkaE/PCMFRV1emG0U0NNbyNNmN5qjQ="
       }
     },
     "rcp": {
       "description": "Eclipse IDE for RCP and RAP Developers",
       "dropUrl": false,
       "hashes": {
-        "x86_64": "sha256-F6mcqyLuN7pf5BbZgnIlY9nJWoybhJn5qe9tvWx7xAo=",
-        "aarch64": "sha256-51qyMXx6ZTiVKUMUbgjL+15KdI+4X3Ud6XbgaOPT75M="
+        "x86_64": "sha256-y5LPLxrNbTSVCUFLULJP4XCnwiEsWUlknDhHIy37tN8=",
+        "aarch64": "sha256-cQn0NtPQpsK7L7RYO3jpap4MmQBuHpMjiJYl+z6d2nc="
       }
     }
   }
