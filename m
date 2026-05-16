From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rhvoice: 1.16.5 -> 1.18.4
Date: Sat, 16 May 2026 02:28:45 +0000
Message-ID: <492842.c4465183137@nixpkgs.nixlore.dev>
In-Reply-To: <492842@nixpkgs.nixlore.dev>
References: <492842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492842#issuecomment-4465183137
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#492842](https://github.com/NixOS/nixpkgs/pull/492842)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 492842`
Commit: [`1979595bcfc6f66854b41d51d0e25f2a9f291ec6`](https://github.com/NixOS/nixpkgs/commit/1979595bcfc6f66854b41d51d0e25f2a9f291ec6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1979595bcfc6f66854b41d51d0e25f2a9f291ec6..pull/492842/head))
Merge: [`790f4350465d92ac9e3b722cfd17f626bbb4370b`](https://github.com/NixOS/nixpkgs/commit/790f4350465d92ac9e3b722cfd17f626bbb4370b)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/25949943449

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-492842-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/s52nmppz6g73d112jj6wbaypwdl389dx-rhvoice-1.18.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-492842-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/f54q00gpgbpwyh55690mhnrxhk233ady-rhvoice-1.18.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rhvoice

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rhvoice

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- rhvoice

---

Error logs: `x86_64-darwin`

rhvoice
<pre>      RHVoice::dtree::str_equal::test(RHVoice::value const&amp;) const in dtree.os
      RHVoice::dtree::less::test(RHVoice::value const&amp;) const in dtree.os
      RHVoice::dtree::grater::test(RHVoice::value const&amp;) const in dtree.os
      RHVoice::sentence::append_key::execute(RHVoice::utterance&amp;) const in document.os
      RHVoice::sentence::apply_verbosity_settings(RHVoice::utterance&amp;) const in document.os
      RHVoice::sentence::set_spell_single_symbol(RHVoice::utterance&amp;) const in document.os
      ...
  &quot;___gxx_personality_v0&quot;, referenced from:
      RHVoice::io::open_file(std::__1::basic_string&lt;char, std::__1::char_traits&lt;char&gt;, std::__1::allocator&lt;char&gt;&gt; const&amp;, std::__1::basic_string&lt;char, std::__1::char_traits&lt;char&gt;, std::__1::allocator&lt;char&gt;&gt; const&amp;) in io.os
      RHVoice::io::open_ifstream(std::__1::basic_ifstream&lt;char, std::__1::char_traits&lt;char&gt;&gt;&amp;, std::__1::basic_string&lt;char, std::__1::char_traits&lt;char&gt;, std::__1::allocator&lt;char&gt;&gt; const&amp;, bool) in io.os
      RHVoice::io::open_ofstream(std::__1::basic_ofstream&lt;char, std::__1::char_traits&lt;char&gt;&gt;&amp;, std::__1::basic_string&lt;char, std::__1::char_traits&lt;char&gt;, std::__1::allocator&lt;char&gt;&gt; const&amp;, bool) in io.os
      RHVoice::io::open_error::open_error(std::__1::basic_string&lt;char, std::__1::char_traits&lt;char&gt;, std::__1::allocator&lt;char&gt;&gt; const&amp;) in io.os
      std::__1::__shared_ptr_pointer&lt;__sFILE*, int (*)(__sFILE*), std::__1::allocator&lt;__sFILE&gt;&gt;::__on_zero_shared() in io.os
      Dwarf Exception Unwind Info (__eh_frame) in io.os
      RHVoice::path::join(std::__1::basic_string&lt;char, std::__1::char_traits&lt;char&gt;, std::__1::allocator&lt;char&gt;&gt; const&amp;, std::__1::basic_string&lt;char, std::__1::char_traits&lt;char&gt;, std::__1::allocator&lt;char&gt;&gt; const&amp;) in path.os
      ...
ld: symbol(s) not found for architecture x86_64
clang: error: linker command failed with exit code 1 (use -v to see invocation)
scons: *** [build/darwin/core/libRHVoice_core.10.3.0.dylib] Error 1
scons: building terminated because of errors.</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- rhvoice

---

Error logs: `aarch64-darwin`

rhvoice
<pre>      RHVoice::dtree::str_equal::test(RHVoice::value const&amp;) const in dtree.os
      RHVoice::dtree::less::test(RHVoice::value const&amp;) const in dtree.os
      RHVoice::dtree::grater::test(RHVoice::value const&amp;) const in dtree.os
      RHVoice::sentence::append_key::execute(RHVoice::utterance&amp;) const in document.os
      RHVoice::sentence::apply_verbosity_settings(RHVoice::utterance&amp;) const in document.os
      RHVoice::sentence::set_spell_single_symbol(RHVoice::utterance&amp;) const in document.os
      ...
  &quot;___gxx_personality_v0&quot;, referenced from:
      RHVoice::io::open_file(std::__1::basic_string&lt;char, std::__1::char_traits&lt;char&gt;, std::__1::allocator&lt;char&gt;&gt; const&amp;, std::__1::basic_string&lt;char, std::__1::char_traits&lt;char&gt;, std::__1::allocator&lt;char&gt;&gt; const&amp;) in io.os
      RHVoice::io::open_ifstream(std::__1::basic_ifstream&lt;char, std::__1::char_traits&lt;char&gt;&gt;&amp;, std::__1::basic_string&lt;char, std::__1::char_traits&lt;char&gt;, std::__1::allocator&lt;char&gt;&gt; const&amp;, bool) in io.os
      RHVoice::io::open_ofstream(std::__1::basic_ofstream&lt;char, std::__1::char_traits&lt;char&gt;&gt;&amp;, std::__1::basic_string&lt;char, std::__1::char_traits&lt;char&gt;, std::__1::allocator&lt;char&gt;&gt; const&amp;, bool) in io.os
      RHVoice::io::open_error::open_error(std::__1::basic_string&lt;char, std::__1::char_traits&lt;char&gt;, std::__1::allocator&lt;char&gt;&gt; const&amp;) in io.os
      std::__1::__shared_ptr_pointer&lt;__sFILE*, int (*)(__sFILE*), std::__1::allocator&lt;__sFILE&gt;&gt;::__on_zero_shared() in io.os
      RHVoice::path::join(std::__1::basic_string&lt;char, std::__1::char_traits&lt;char&gt;, std::__1::allocator&lt;char&gt;&gt; const&amp;, std::__1::basic_string&lt;char, std::__1::char_traits&lt;char&gt;, std::__1::allocator&lt;char&gt;&gt; const&amp;) in path.os
      RHVoice::path::directory::directory(std::__1::basic_string&lt;char, std::__1::char_traits&lt;char&gt;, std::__1::allocator&lt;char&gt;&gt; const&amp;) in path.os
      ...
ld: symbol(s) not found for architecture arm64
clang: error: linker command failed with exit code 1 (use -v to see invocation)
scons: *** [build/darwin/core/libRHVoice_core.10.3.0.dylib] Error 1
scons: building terminated because of errors.</pre>
