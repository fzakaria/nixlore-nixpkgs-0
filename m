From: "langsjo" <langsjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv: assert that `env` is an attrset
Date: Fri, 18 Jul 2025 02:05:51 +0000
Message-ID: <426211.c3086421175@nixpkgs.nixlore.dev>
In-Reply-To: <426211@nixpkgs.nixlore.dev>
References: <426211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426211#issuecomment-3086421175
X-GitHub-Login: langsjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 426211`
Commit: `3dcde7ce7b7e47636c8041d57efa81ce69bfe6fe`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- httplz
- unbook

  :white_check_mark: 102 packages built:

- actionlint
- alttab
- arcan
- arcan-all-wrapped
- arcan-wrapped
- arcan.dev
- arcan.lib
- arcan.man
- asn
- astroid
- atinout
- automirror
- bash-preexec
- bats
- blogc
- bupstash
- cached-nix-shell
- calibre
- cargo-update
- cat9-wrapped
- chickenPackages_5.chickenEggs.espeak
- cpcfs
- durden-wrapped
- dwarfs
- ekho
- emacspeak
- enroot
- espeak (espeak-ng)
- espeakup
- evil-winrm
- flock
- focus-stack
- gearlever
- geteltorito
- ghi
- git-identity
- google-guest-agent
- google-guest-configs
- gruut (python313Packages.gruut)
- gruut-ipa (python313Packages.gruut-ipa)
- gruut-ipa.dist (python313Packages.gruut-ipa.dist)
- gruut.dist (python313Packages.gruut.dist)
- ipcalc
- ipp-usb
- jogger
- kicadAddons.kikit
- kicadAddons.kikit-library
- kikit
- kikit.dist
- klavaro
- linux-router
- linux-router-without-wifi
- linux-wifi-hotspot
- locate-dominating-file
- mob
- ocserv
- packcc
- phonemizer (python313Packages.phonemizer)
- phonemizer.dist (python313Packages.phonemizer.dist)
- piper-phonemize
- piper-tts
- pipeworld-wrapped
- prio-wrapped
- python312Packages.espeak-phonemizer
- python312Packages.espeak-phonemizer.dist
- python312Packages.gruut
- python312Packages.gruut-ipa
- python312Packages.gruut-ipa.dist
- python312Packages.gruut.dist
- python312Packages.kokoro
- python312Packages.kokoro.dist
- python312Packages.misaki
- python312Packages.misaki.dist
- python312Packages.phonemizer
- python312Packages.phonemizer.dist
- python312Packages.piper-phonemize
- python312Packages.piper-phonemize.dist
- python313Packages.espeak-phonemizer
- python313Packages.espeak-phonemizer.dist
- python313Packages.kokoro
- python313Packages.kokoro.dist
- python313Packages.misaki
- python313Packages.misaki.dist
- python313Packages.piper-phonemize
- python313Packages.piper-phonemize.dist
- ronn
- roundup
- sbomnix
- sbomnix.dist
- speechd
- sycl-info
- termimage
- vulnix
- vulnix.dist
- vulnix.doc
- vulnix.man
- windmill
- wordbook
- xarcan
- zerotierone
- zerotierone.man
- zram-generator

---

Error logs: `x86_64-linux`

httplz
<pre>   |
71 | unsafe impl Trait for ::std::marker::Send + Sync { }
   | ------------------------------------------------ first implementation here
72 | unsafe impl Trait for ::std::marker::Send + Send + Sync { }
73 | unsafe impl Trait for ::std::marker::Sync + Send { }
   | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ conflicting implementation for `(dyn Send + Sync + 'static)`

error[E0119]: conflicting implementations of trait `Trait` for type `(dyn Send + Sync + 'static)`
  --> /build/httplz-1.13.2-vendor/traitobject-0.1.0/src/impls.rs:75:1
   |
71 | unsafe impl Trait for ::std::marker::Send + Sync { }
   | ------------------------------------------------ first implementation here
...
75 | unsafe impl Trait for ::std::marker::Sync + Send + Sync { }
   | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ conflicting implementation for `(dyn Send + Sync + 'static)`

   Compiling bitflags v1.3.2
For more information about this error, try `rustc --explain E0119`.
error: could not compile `traitobject` (lib) due to 3 previous errors
warning: build failed, waiting for other jobs to finish...</pre>
