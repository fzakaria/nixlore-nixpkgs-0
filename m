From: "puiyq" <puiyq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musescore: 4.5.2-unstable-2025-07-03 -> 4.6.0
Date: Sun, 05 Oct 2025 14:56:51 +0000
Message-ID: <448796.c3369112603@nixpkgs.nixlore.dev>
In-Reply-To: <448796@nixpkgs.nixlore.dev>
References: <448796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448796#issuecomment-3369112603
X-GitHub-Login: puiyq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 448796`
Commit: [`19b5c574766a1f08bd00e1069cb812531a20c607`](https://github.com/NixOS/nixpkgs/commit/19b5c574766a1f08bd00e1069cb812531a20c607) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/19b5c574766a1f08bd00e1069cb812531a20c607..pull/448796/head))
Merge: [`ec2c7b6c23067c56d1721c44e7cbf7fee4d4854c`](https://github.com/NixOS/nixpkgs/commit/ec2c7b6c23067c56d1721c44e7cbf7fee4d4854c)

Logs: https://github.com/yapxuan/nixpkgs-review-gha/actions/runs/18259831431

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
<pre>/nix/build/nix-36476-2152211222/source/src/framework/global/types/string.h:158:64: warning: implicit conversion from &#x27;const char16_t&#x27; to &#x27;char32_t&#x27; may change the meaning of the represented code unit [-Wcharacter-conversion]
  158 |     inline bool isLowSurrogate() const { return isLowSurrogate(m_ch); }
      |                                                 ~~~~~~~~~~~~~~ ^~~~
/nix/build/nix-36476-2152211222/source/src/framework/global/types/string.h:159:58: warning: implicit conversion from &#x27;const char16_t&#x27; to &#x27;char32_t&#x27; may change the meaning of the represented code unit [-Wcharacter-conversion]
  159 |     inline bool isSurrogate() const { return isSurrogate(m_ch); }
      |                                              ~~~~~~~~~~~ ^~~~
In file included from /nix/build/nix-36476-2152211222/source/build/src/project/CMakeFiles/project.dir/Unity/unity_0_cxx.cxx:4:
In file included from /nix/build/nix-36476-2152211222/source/build/src/project/project_autogen/mocs_compilation.cpp:2:
In file included from /nix/build/nix-36476-2152211222/source/build/src/project/project_autogen/EGDWYGFDBT/moc_opensaveprojectscenario.cpp:9:
In file included from /nix/build/nix-36476-2152211222/source/build/src/project/project_autogen/EGDWYGFDBT/../../../../../src/project/internal/opensaveprojectscenario.h:26:
In file included from /nix/build/nix-36476-2152211222/source/build/src/project/project_autogen/EGDWYGFDBT/../../../../../src/project/internal/iopensaveprojectscenario.h:27:
In file included from /nix/build/nix-36476-2152211222/source/src/project/inotationproject.h:31:
In file included from /nix/build/nix-36476-2152211222/source/src/project/iprojectaudiosettings.h:31:
In file included from /nix/build/nix-36476-2152211222/source/src/notation/inotationsolomutestate.h:28:
In file included from /nix/build/nix-36476-2152211222/source/src/notation/notationtypes.h:47:
/nix/build/nix-36476-2152211222/source/src/engraving/dom/note.h:383:28: warning: virtual method &#x27;lastElementBeforeSegment&#x27; is inside a &#x27;final&#x27; class and can never be overridden [-Wunnecessary-virtual-specifier]
  383 |     virtual EngravingItem* lastElementBeforeSegment();
      |                            ^
4 warnings generated.
ninja: build stopped: subcommand failed.</pre>

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- musescore
