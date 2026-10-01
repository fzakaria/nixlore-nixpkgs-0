From: "flyingpeakock" <flyingpeakock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazarus: fix build
Date: Thu, 01 Oct 2026 06:23:51 +0000
Message-ID: <568901.c5925938732@nixpkgs.nixlore.dev>
In-Reply-To: <568901@nixpkgs.nixlore.dev>
References: <568901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568901#issuecomment-5925938732
X-GitHub-Login: flyingpeakock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 568901`
Commit: `ba994fb04ff3f4771fb8c34f59b81f6c71c2710e`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- transgui

  ✅ 12 packages built:

- doublecmd
- ddrescueview
- cudatext (cudatext-qt)
- lazarus
- lazarus-qt5
- lazpaint
- cudatext-gtk
- lazarus-qt6
- heidisql
- peazip
- tomboy-ng
- goverlay

---

transgui
<pre>/nix/store/d77xs8h07m5x6yfjxbpmj5acgmhdvn0c-lazarus-gtk3-4.8-0/share/lazarus/lcl/interfaces/./gtk2/gtk2extra.inc(36,22) Hint: (5057) Local variable &quot;Value&quot; does not seem to be initialized
/nix/store/d77xs8h07m5x6yfjxbpmj5acgmhdvn0c-lazarus-gtk3-4.8-0/share/lazarus/lcl/interfaces/./gtk2/gtk2extra.pp(39,1) Error: (9003) Can&#x27;t create object file: /homeless-shelter/.lazarus/lib/units/x86_64-linux/gtk2/gtk2extra.o (error code: 2)
/nix/store/d77xs8h07m5x6yfjxbpmj5acgmhdvn0c-lazarus-gtk3-4.8-0/share/lazarus/lcl/interfaces/./gtk2/gtk2extra.pp(39,1) Fatal: Can&#x27;t create object /homeless-shelter/.lazarus/lib/units/x86_64-linux/gtk2/gtk2extra.o
Fatal: (1018) Compilation aborted
Error: /nix/store/jw7p91vl0cvnsas3gk9planrr9m52vkw-fpc-3.2.2/bin/ppcx64 returned an error exitcode

  $00000000004AC0FA
  $00000000004A78B5
  $000000000040310A
  $000000000050EB79
  $0000000000585CE9
  $0000000000581C16
  $00000000005FFF0F
  $0000000000514878
  $0000000000976DFE
Error: (lazbuild) Error writing file
Unable to write state file &quot;/homeless-shelter/.lazarus/lib/units/x86_64-linux/gtk2/lcl.compiled&quot;
of package LCL 4.8.
Error: Unable to create file &quot;/homeless-shelter/.lazarus/lib/units/x86_64-linux/gtk2/lcl.compiled&quot;: No such file or directory
lazbuild is non interactive, aborting now.</pre>
