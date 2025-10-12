From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musescore: 4.6.1 -> 4.6.2
Date: Sun, 12 Oct 2025 00:22:13 +0000
Message-ID: <451166.c3393763200@nixpkgs.nixlore.dev>
In-Reply-To: <451166@nixpkgs.nixlore.dev>
References: <451166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451166#issuecomment-3393763200
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 451166`
Commit: [`c88afa777f069aec973cc80440d0c17c2e5da8a2`](https://github.com/NixOS/nixpkgs/commit/c88afa777f069aec973cc80440d0c17c2e5da8a2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c88afa777f069aec973cc80440d0c17c2e5da8a2..pull/451166/head))
Merge: [`7d50ba43e88cdd066b4c83eab9654ddfa66ee590`](https://github.com/NixOS/nixpkgs/commit/7d50ba43e88cdd066b4c83eab9654ddfa66ee590)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18436028877

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- musescore

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- musescore

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- musescore

---

Error logs: `x86_64-darwin`

musescore
<pre>In file included from /nix/build/nix-14242-3228599736/source/src/framework/global/internal/baseapplication.h:25:
In file included from /nix/build/nix-14242-3228599736/source/src/framework/global/internal/../iapplication.h:27:
/nix/build/nix-14242-3228599736/source/src/framework/global/internal/../types/string.h:157:66: warning: implicit conversion from &#x27;const char16_t&#x27; to &#x27;char32_t&#x27; may change the meaning of the represented code unit [-Wcharacter-conversion]
  157 |     inline bool isHighSurrogate() const { return isHighSurrogate(m_ch); }
      |                                                  ~~~~~~~~~~~~~~~ ^~~~
/nix/build/nix-14242-3228599736/source/src/framework/global/internal/../types/string.h:158:64: warning: implicit conversion from &#x27;const char16_t&#x27; to &#x27;char32_t&#x27; may change the meaning of the represented code unit [-Wcharacter-conversion]
  158 |     inline bool isLowSurrogate() const { return isLowSurrogate(m_ch); }
      |                                                 ~~~~~~~~~~~~~~ ^~~~
/nix/build/nix-14242-3228599736/source/src/framework/global/internal/../types/string.h:159:58: warning: implicit conversion from &#x27;const char16_t&#x27; to &#x27;char32_t&#x27; may change the meaning of the represented code unit [-Wcharacter-conversion]
  159 |     inline bool isSurrogate() const { return isSurrogate(m_ch); }
      |                                              ~~~~~~~~~~~ ^~~~
In file included from /nix/build/nix-14242-3228599736/source/src/app/internal/consoleapp.cpp:23:
In file included from /nix/build/nix-14242-3228599736/source/src/app/internal/consoleapp.h:44:
In file included from /nix/build/nix-14242-3228599736/source/src/notation/inotationconfiguration.h:32:
In file included from /nix/build/nix-14242-3228599736/source/src/notation/notationtypes.h:47:
/nix/build/nix-14242-3228599736/source/src/engraving/dom/note.h:383:28: warning: virtual method &#x27;lastElementBeforeSegment&#x27; is inside a &#x27;final&#x27; class and can never be overridden [-Wunnecessary-virtual-specifier]
  383 |     virtual EngravingItem* lastElementBeforeSegment();
      |                            ^
4 warnings generated.
ninja: build stopped: subcommand failed.</pre>

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- musescore
