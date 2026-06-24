From: "mBornand" <mBornand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf-unwrapped: 152.0.1-2 -> 152.0.2-1
Date: Wed, 24 Jun 2026 17:20:43 +0000
Message-ID: <535019.c4791887915@nixpkgs.nixlore.dev>
In-Reply-To: <535019@nixpkgs.nixlore.dev>
References: <535019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535019#issuecomment-4791887915
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 535019`
Commit: `29ed75310c285c9b588c67c7f01b4276ac53c861`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- librewolf-unwrapped

---

librewolf-unwrapped
<pre> 0:30.08(B     )(B(B
 0:30.08(B   File &quot;/build/firefox-152.0.2/python/mozbuild/mozbuild/frontend/emitter.py&quot;, line 632, in _rust_library(B(B
 0:30.08(B     raise SandboxValidationError((B(B
 0:30.08(B     ...&lt;3 lines&gt;...(B(B
 0:30.08(B     )(B(B
 0:30.08(B mozbuild.frontend.reader.SandboxValidationError:(B(B
 0:30.08(B ==============================(B(B
 0:30.08(B FATAL ERROR PROCESSING MOZBUILD FILE(B(B
 0:30.08(B ==============================(B(B
 0:30.08(B (B(B
 0:30.08(B The error occurred while processing the following file or one of the files it includes:(B(B
 0:30.08(B (B(B
 0:30.08(B     /build/firefox-152.0.2/toolkit/library/rust/moz.build(B(B
 0:30.08(B (B(B
 0:30.08(B The error occurred when validating the result of the execution. The reported error is:(B(B
 0:30.08(B (B(B
 0:30.08(B     features for gkrust should not contain duplicates: [&#x27;gkrust-shared/for_xul&#x27;, &#x27;gkrust-shared/cubeb_pulse_rust&#x27;, &#x27;gkrust-shared/cubeb-remoting&#x27;, &#x27;gkrust-shared/moz_memory&#x27;, &#x27;gkrust-shared/moz_places&#x27;, &#x27;gkrust-shared/gecko_profiler_parse_elf&#x27;, &#x27;gkrust-shared/webrtc&#x27;, &#x27;gkrust-shared/glean_with_gecko&#x27;, &#x27;gkrust-shared/glean_disable_upload&#x27;, &#x27;gkrust-shared/with_dbus&#x27;, &#x27;gkrust-shared/webmidi_midir_impl&#x27;, &#x27;gkrust-shared/icu4x&#x27;, &#x27;gkrust-shared/jxl_decoder&#x27;, &#x27;gkrust-shared/glean_disable_upload&#x27;](B(B
 0:30.08(B (B(B
 0:30.08(B (B(B
 0:31.43(B E(B *** Fix above errors and then restart with &quot;./mach build&quot;(B(B</pre>
