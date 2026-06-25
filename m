From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] quickmem: 0.3.0 -> 1.0.0
Date: Thu, 25 Jun 2026 17:34:14 +0000
Message-ID: <535045.c4802440855@nixpkgs.nixlore.dev>
In-Reply-To: <535045@nixpkgs.nixlore.dev>
References: <535045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535045#issuecomment-4802440855
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 535045`
Commit: `33d9759befdf701ea1b6af5ba4609e491b4dabf0`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- arpa2-leaf

  :white_check_mark: 5 packages built:

- lillydap
- quick-sasl
- quickder
- quickmem
- tlspool

---

arpa2-leaf
<pre> * Quick-DER (required version &gt;= 1.7.0), Quick-and-easy DER, &lt;https://gitlab.com/arpa2/quick-der&gt;
   LDAP data decoding
 * LillyDAP (required version &gt;= 1.0.0), Light LDAP toolkit, &lt;https://gitlab.com/arpa2/lillydap&gt;
   LDAP callbacks
 * Quick-SASL (required version &gt;= 0.11), Quick-and-easy SASL, &lt;https://gitlab.com/arpa2/Quick-SASL&gt;
   SASL authentication

-- The following REQUIRED packages have not been found:

 * Quick-MEM (required version &gt;= 0.3.0), Quick-and-easy MEM, &lt;https://gitlab.com/arpa2/Quick-MEM&gt;
   Memory pool handling

CMake Error at /nix/store/r9941n32g4wyvggz2703dlplbdq8a6rd-cmake-4.1.2/share/cmake-4.1/Modules/FeatureSummary.cmake:499 (message):
  feature_summary() Error: REQUIRED package(s) are missing, aborting CMake
  run.
Call Stack (most recent call first):
  CMakeLists.txt:86 (feature_summary)

-- Configuring incomplete, errors occurred!</pre>
