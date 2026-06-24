From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] quickmem: 0.3.0 -> 1.0.0
Date: Wed, 24 Jun 2026 19:34:34 +0000
Message-ID: <535045.c4792950413@nixpkgs.nixlore.dev>
In-Reply-To: <535045@nixpkgs.nixlore.dev>
References: <535045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535045#issuecomment-4792950413
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 535045`
Commit: `88fadfaafaf33fdbae81324aa81e14c48dc772f5`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- arpa2-leaf
- quick-sasl

  :white_check_mark: 4 packages built:

- lillydap
- quickder
- quickmem
- tlspool

---

quick-sasl
<pre>   Common Error tables to produce meaningful errors in other components

-- The following OPTIONAL packages have not been found:

 * Doxygen, &lt;https://www.doxygen.nl/&gt;
   Produce browsable documentation for Quick-SASL and Quick-DiaSASL code

-- The following REQUIRED packages have not been found:

 * Quick-DERMEM (required version &gt;= 1.5.2), &lt;https://gitlab.com/arpa2/quick-der/&gt;
 * Quick-MEM (required version &gt;= 0.1.0), &lt;https://gitlab.com/arpa2/Quick-MEM/&gt;

CMake Error at /nix/store/r9941n32g4wyvggz2703dlplbdq8a6rd-cmake-4.1.2/share/cmake-4.1/Modules/FeatureSummary.cmake:499 (message):
  feature_summary() Error: REQUIRED package(s) are missing, aborting CMake
  run.
Call Stack (most recent call first):
  CMakeLists.txt:110 (feature_summary)

-- Configuring incomplete, errors occurred!</pre>
