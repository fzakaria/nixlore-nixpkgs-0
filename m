From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] espeak-ng: fix build with cmake4
Date: Tue, 07 Oct 2025 10:14:11 +0000
Message-ID: <449408.c3376144073@nixpkgs.nixlore.dev>
In-Reply-To: <449408@nixpkgs.nixlore.dev>
References: <449408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449408#issuecomment-3376144073
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 449408`
Commit: [`6b159c041296f723fb015d8f7f8a79376ac74e33`](https://github.com/NixOS/nixpkgs/commit/6b159c041296f723fb015d8f7f8a79376ac74e33) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6b159c041296f723fb015d8f7f8a79376ac74e33..pull/449408/head))
Merge: [`623bcfd50f7a79aabc2145498dfe8d2225fd9461`](https://github.com/NixOS/nixpkgs/commit/623bcfd50f7a79aabc2145498dfe8d2225fd9461)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18307619298

---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- calibre
- piper-tts
- piper-tts.dist
- unbook
- wyoming-piper
- wyoming-piper.dist

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- calibre
- unbook

  :white_check_mark: 4 packages built:

- piper-tts
- piper-tts.dist
- wyoming-piper
- wyoming-piper.dist

---

Error logs: `aarch64-linux`

calibre
<pre>test_fsevents (calibre.test_build.BuildTest.test_fsevents) ... skipped &#x27;FSEvents only present on OS X&#x27; [0.0 s]
test_html2text (calibre.test_build.BuildTest.test_html2text) ... ok [0.0 s]
test_html5_parser (calibre.test_build.BuildTest.test_html5_parser) ... ok [0.0 s]
test_html5lib (calibre.test_build.BuildTest.test_html5lib) ... ok [0.0 s]
test_hunspell (calibre.test_build.BuildTest.test_hunspell) ... ok [0.0 s]
test_imaging (calibre.test_build.BuildTest.test_imaging) ... ok [0.0 s]
test_loaders (calibre.test_build.BuildTest.test_loaders) ... ok [0.0 s]
test_lxml (calibre.test_build.BuildTest.test_lxml) ... ok [0.0 s]
test_lzma (calibre.test_build.BuildTest.test_lzma) ... ok [0.0 s]
test_markdown (calibre.test_build.BuildTest.test_markdown) ... ok [0.0 s]
test_msgpack (calibre.test_build.BuildTest.test_msgpack) ... ok [0.1 s]
test_netifaces (calibre.test_build.BuildTest.test_netifaces) ... ok [0.0 s]
test_openssl (calibre.test_build.BuildTest.test_openssl) ... ok [0.0 s]
test_plugins (calibre.test_build.BuildTest.test_plugins) ... Error in cpuinfo: failed to parse the list of possible processors in /sys/devices/system/cpu/possible
Error in cpuinfo: failed to parse the list of present processors in /sys/devices/system/cpu/present
Error in cpuinfo: failed to parse both lists of possible and present processors
terminate called after throwing an instance of &#x27;onnxruntime::OnnxRuntimeException&#x27;
  what():  /build/source/include/onnxruntime/core/common/logging/logging.h:371 static const onnxruntime::logging::Logger&amp; onnxruntime::logging::LoggingManager::DefaultLogger() Attempt to use DefaultLogger but none has been registered.

/nix/store/3hinhazfa9ba69id3hz5nliska3c88k5-stdenv-linux/setup: line 1774: 18486 Aborted                    (core dumped) python setup.py test ${EXCLUDED_FLAGS[@]}</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- piper-tts
- piper-tts.dist
- wyoming-piper
- wyoming-piper.dist

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- piper-tts
- piper-tts.dist
- wyoming-piper
- wyoming-piper.dist
