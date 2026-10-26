From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openroad: 26Q2 -> 26Q3
Date: Mon, 26 Oct 2026 22:17:18 +0000
Message-ID: <551828.c6428641276@nixpkgs.nixlore.dev>
In-Reply-To: <551828@nixpkgs.nixlore.dev>
References: <551828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551828#issuecomment-6428641276
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 551828`
Commit: `770d66252b987c5bfaef69951ef77c76e02e8fbc`

---
### `x86_64-linux`

  ✅ 5 packages built:

- python313Packages.libparse-python
- python314Packages.libparse-python
- klayout
- openroad
- librelane

---
### `aarch64-linux`

  ✅ 5 packages built:

- python314Packages.libparse-python
- python313Packages.libparse-python
- klayout
- openroad
- librelane

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- openroad

  ✅ 1 package built:

- klayout

---

openroad
<pre>      |   ^
/nix/store/7lrxvdz10v3qpcwm0ijlpd4jhaq7v66h-fmt-12.2.0-dev/include/fmt/base.h:241:28: note: expanded from macro &#x27;FMT_DEPRECATED&#x27;
  241 | #  define FMT_DEPRECATED [[deprecated]]
      |                            ^
In file included from /nix/var/nix/builds/nix-40974-2206738280/source/third-party/slang-elab/third_party/slang/source/ast/Symbol.cpp:16:
/nix/var/nix/builds/nix-40974-2206738280/source/third-party/slang-elab/third_party/slang/source/../include/slang/text/FormatBuffer.h:23:55: warning: &#x27;operator const fmt::basic_string_view&lt;char&gt; &amp;&#x27; is deprecated [-Wdeprecated-declarations]
   23 |         fmt::detail::vformat_to(buf, fmt::string_view(fmt), fmt::make_format_args(args...));
      |                                                       ^
/nix/var/nix/builds/nix-40974-2206738280/source/third-party/slang-elab/third_party/slang/source/ast/Symbol.cpp:184:24: note: in instantiation of function template specialization &#x27;slang::FormatBuffer::format&lt;int&gt;&#x27; requested here
  184 |                 buffer.format(&quot;[{}]&quot;, int32_t(arrayPath[i]) + instanceDims[i].lower());
      |                        ^
/nix/store/7lrxvdz10v3qpcwm0ijlpd4jhaq7v66h-fmt-12.2.0-dev/include/fmt/base.h:2728:3: note: &#x27;operator const fmt::basic_string_view&lt;char&gt; &amp;&#x27; has been explicitly marked deprecated here
 2728 |   FMT_DEPRECATED operator const string_view&amp;() const { return str; }
      |   ^
/nix/store/7lrxvdz10v3qpcwm0ijlpd4jhaq7v66h-fmt-12.2.0-dev/include/fmt/base.h:241:28: note: expanded from macro &#x27;FMT_DEPRECATED&#x27;
  241 | #  define FMT_DEPRECATED [[deprecated]]
      |                            ^
4 warnings generated.
[ 62%] Built target slang_slang
make: *** [Makefile:136: all] Error 2</pre>
