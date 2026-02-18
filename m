From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dovecot: add missing dependency libxcrypt, set strictDeps to true, fix broken test
Date: Wed, 18 Feb 2026 22:56:12 +0000
Message-ID: <491890.c3923635142@nixpkgs.nixlore.dev>
In-Reply-To: <491890@nixpkgs.nixlore.dev>
References: <491890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491890#issuecomment-3923635142
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 491890`
Commit: [`ac898ef18e16af71ef936e7f1dfcaa97b985e910`](https://github.com/NixOS/nixpkgs/commit/ac898ef18e16af71ef936e7f1dfcaa97b985e910) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ac898ef18e16af71ef936e7f1dfcaa97b985e910..pull/491890/head))
Merge: [`603cdc0abad608ad4067d8db4f08dec870633415`](https://github.com/NixOS/nixpkgs/commit/603cdc0abad608ad4067d8db4f08dec870633415)

Logs: https://github.com/magicquark/nixpkgs-review-gha/actions/runs/22160618484

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- dovecot
- dovecot-fts-flatcurve
- dovecot_pigeonhole

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- dovecot
- dovecot-fts-flatcurve
- dovecot_pigeonhole

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- dovecot
- dovecot-fts-flatcurve
- dovecot_pigeonhole

---

Error logs: `x86_64-darwin`

dovecot
<pre>      _openssl_iostream_handle_error in iostream-openssl.o
      _openssl_iostream_create in iostream-openssl.o
      _openssl_iostream_get_security_string in iostream-openssl.o
      _openssl_iostream_use_certificate in iostream-openssl.o
      _openssl_iostream_verify_client_cert in iostream-openssl.o
      _openssl_cert_match_name in iostream-openssl-common.o
      ...
ld: symbol(s) not found for architecture x86_64
clang: error: linker command failed with exit code 1 (use -v to see invocation)
libtool: link: ar cr .libs/libssl_iostream.a .libs/iostream-ssl.o .libs/iostream-ssl-context-cache.o .libs/iostream-ssl-test.o
make[3]: *** [Makefile:651: libssl_iostream_openssl.la] Error 1
make[3]: *** Waiting for unfinished jobs....
libtool: link: ranlib .libs/libssl_iostream.a
libtool: link: ( cd &quot;.libs&quot; &amp;&amp; rm -f &quot;libssl_iostream.la&quot; &amp;&amp; ln -s &quot;../libssl_iostream.la&quot; &quot;libssl_iostream.la&quot; )
make[3]: Leaving directory &#x27;/nix/build/nix-3456-743786088/dovecot-2.3.21.1/src/lib-ssl-iostream&#x27;
make[2]: *** [Makefile:573: all-recursive] Error 1
make[2]: Leaving directory &#x27;/nix/build/nix-3456-743786088/dovecot-2.3.21.1/src&#x27;
make[1]: *** [Makefile:704: all-recursive] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-3456-743786088/dovecot-2.3.21.1&#x27;
make: *** [Makefile:548: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- dovecot
- dovecot-fts-flatcurve
- dovecot_pigeonhole

---

Error logs: `aarch64-darwin`

dovecot
<pre>      _dovecot_openssl_common_global_set_engine in dovecot-openssl-common.o
      _openssl_iostream_handle_error in iostream-openssl.o
      _openssl_iostream_create in iostream-openssl.o
      _openssl_iostream_get_security_string in iostream-openssl.o
      _openssl_iostream_use_certificate in iostream-openssl.o
      _openssl_iostream_verify_client_cert in iostream-openssl.o
      _openssl_cert_match_name in iostream-openssl-common.o
      ...
ld: symbol(s) not found for architecture arm64
libtool: link: ranlib .libs/libssl_iostream.a
clang: error: linker command failed with exit code 1 (use -v to see invocation)
make[3]: *** [Makefile:651: libssl_iostream_openssl.la] Error 1
make[3]: *** Waiting for unfinished jobs....
libtool: link: ( cd &quot;.libs&quot; &amp;&amp; rm -f &quot;libssl_iostream.la&quot; &amp;&amp; ln -s &quot;../libssl_iostream.la&quot; &quot;libssl_iostream.la&quot; )
make[3]: Leaving directory &#x27;/nix/build/nix-4544-3097285925/dovecot-2.3.21.1/src/lib-ssl-iostream&#x27;
make[2]: *** [Makefile:573: all-recursive] Error 1
make[2]: Leaving directory &#x27;/nix/build/nix-4544-3097285925/dovecot-2.3.21.1/src&#x27;
make[1]: *** [Makefile:704: all-recursive] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-4544-3097285925/dovecot-2.3.21.1&#x27;
make: *** [Makefile:548: all] Error 2</pre>
