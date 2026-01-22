From: "dbeley" <dbeley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpegthumbnailer: 2.2.3 -> 2.3.0
Date: Thu, 22 Jan 2026 22:16:56 +0000
Message-ID: <482819.c3787022063@nixpkgs.nixlore.dev>
In-Reply-To: <482819@nixpkgs.nixlore.dev>
References: <482819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482819#issuecomment-3787022063
X-GitHub-Login: dbeley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 482819`
Commit: `9189a550b34ecafff10e40de6a962a5a57bf3ffc`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- spaceFM

  :white_check_mark: 5 packages built:

- ctpv
- ffmpegthumbnailer
- fzf-preview
- geeqie
- tumbler

---

Error logs: `x86_64-linux`

spaceFM
<pre>./settings.h:453:45: note: expected &#x27;void (*)(void)&#x27; but argument is of type &#x27;void (*)(GtkMenuItem *, XSet *)&#x27; {aka &#x27;void (*)(struct _GtkMenuItem *, XSet *)&#x27;}
  453 | XSet* xset_set_cb( const char* name, void (*cb_func) (), gpointer cb_data );
      |                                      ~~~~~~~^~~~~~~~~~~
ptk/ptk-file-browser.c:1201:6: note: &#x27;on_status_middle_click_config&#x27; declared here
 1201 | void on_status_middle_click_config( GtkMenuItem *menuitem, XSet* set )
      |      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
ptk/ptk-file-browser.c:1247:33: error: passing argument 2 of &#x27;xset_set_cb&#x27; from incompatible pointer type [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
 1247 |     xset_set_cb( &quot;status_hide&quot;, on_status_middle_click_config, set );
      |                                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                 |
      |                                 void (*)(GtkMenuItem *, XSet *) {aka void (*)(struct _GtkMenuItem *, XSet *)}
./settings.h:453:45: note: expected &#x27;void (*)(void)&#x27; but argument is of type &#x27;void (*)(GtkMenuItem *, XSet *)&#x27; {aka &#x27;void (*)(struct _GtkMenuItem *, XSet *)&#x27;}
  453 | XSet* xset_set_cb( const char* name, void (*cb_func) (), gpointer cb_data );
      |                                      ~~~~~~~^~~~~~~~~~~
ptk/ptk-file-browser.c:1201:6: note: &#x27;on_status_middle_click_config&#x27; declared here
 1201 | void on_status_middle_click_config( GtkMenuItem *menuitem, XSet* set )
      |      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
make[1]: *** [Makefile:1255: ptk/spacefm-ptk-file-browser.o] Error 1
make[1]: Leaving directory &#x27;/build/source/src&#x27;
make: *** [Makefile:507: all-recursive] Error 1</pre>
