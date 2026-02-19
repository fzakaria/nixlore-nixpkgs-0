From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] treewide: move CFLAGS into env for structuredAttrs
Date: Thu, 19 Feb 2026 18:48:49 +0000
Message-ID: <492201.c3929220322@nixpkgs.nixlore.dev>
In-Reply-To: <492201@nixpkgs.nixlore.dev>
References: <492201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492201#issuecomment-3929220322
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 492201`
Commit: `2a29f30f7508af75b780276891a7dc664893747f`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- eflite

  :white_check_mark: 5 packages built:

- curlftpfs
- dvtm
- dvtm-unstable
- dvtm-unstable.man
- dvtm.man

---

Error logs: `x86_64-linux`

eflite
<pre>gcc -g -O2 -Wall -DCST_AUDIO_ALSA -I. -I/nix/store/g4rhs0jqhf6309jvlc4fdf34vkawslb6-flite-2.2-dev/include/flite -DREGISTER_VOX=register_cmu_us_kal -DSTANDALONE -DEFLITE -c -o fs.o fs.c
gcc -g -O2 -Wall   -c -o es.o es.c
es.c: In function &#x27;parse&#x27;:
es.c:570:24: error: too many arguments to function &#x27;es_synthesize&#x27;; expected 0, have 1
  570 |     if (text_buffered) es_synthesize(client);
      |                        ^~~~~~~~~~~~~ ~~~~~~
es.c:386:6: note: declared here
  386 | void es_synthesize()
      |      ^~~~~~~~~~~~~
es.c:580:24: error: too many arguments to function &#x27;es_synthesize&#x27;; expected 0, have 1
  580 |     if (text_buffered) es_synthesize(client);
      |                        ^~~~~~~~~~~~~ ~~~~~~
es.c:386:6: note: declared here
  386 | void es_synthesize()
      |      ^~~~~~~~~~~~~
es.c: In function &#x27;main&#x27;:
es.c:879:15: warning: ignoring return value of &#x27;daemon&#x27; declared with attribute &#x27;8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Common-Function-Attributes.html#index-warn_005funused_005fresult-function-attributewarn_unused_result8;;&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result8;;]
  879 |   if (!debug) daemon(0, 0);
      |               ^~~~~~~~~~~~
make: *** [&lt;builtin&gt;: es.o] Error 1</pre>
