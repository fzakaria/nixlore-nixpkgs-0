From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notion: test
Date: Sun, 01 Feb 2026 22:09:50 +0000
Message-ID: <486046.c3832144351@nixpkgs.nixlore.dev>
In-Reply-To: <486046@nixpkgs.nixlore.dev>
References: <486046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486046#issuecomment-3832144351
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 486046`
Commit: `8a871837c1520c6519ddb829b0aadf3951aba137`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- notion
- notion.man

---

Error logs: `x86_64-linux`

notion
<pre>      |              ^
obj.c:131:14: warning: ISO C forbids conversion of function pointer to object pointer type [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-pedantic-Wpedantic8;;]
  131 |     void *bf=(void*)((DynFunTab*)b)-&gt;func;
      |              ^
obj.c: In function &#x27;lookup_dynfun&#x27;:
obj.c:192:20: warning: ISO C forbids conversion of function pointer to object pointer type [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-pedantic-Wpedantic8;;]
  192 |                 if((void*)df[ndx].func==(void*)func){
      |                    ^
obj.c:192:41: warning: ISO C forbids conversion of function pointer to object pointer type [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-pedantic-Wpedantic8;;]
  192 |                 if((void*)df[ndx].func==(void*)func){
      |                                         ^
obj.c:196:20: warning: ISO C forbids conversion of function pointer to object pointer type [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-pedantic-Wpedantic8;;]
  196 |                 if((void*)df[ndx].func&lt;(void*)func)
      |                    ^
obj.c:196:40: warning: ISO C forbids conversion of function pointer to object pointer type [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-pedantic-Wpedantic8;;]
  196 |                 if((void*)df[ndx].func&lt;(void*)func)
      |                                        ^
make[1]: *** [&lt;builtin&gt;: obj.o] Error 1
make[1]: Leaving directory &#x27;/build/source/libtu&#x27;
make: *** [build/rules.mk:175: subdirs] Error 2</pre>
