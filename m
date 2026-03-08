From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octavePackages.gsl: Propagate libgsl to octave.withPackages environment
Date: Sun, 08 Mar 2026 18:01:59 +0000
Message-ID: <496585.c4019682808@nixpkgs.nixlore.dev>
In-Reply-To: <496585@nixpkgs.nixlore.dev>
References: <496585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496585#issuecomment-4019682808
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 496585`
Commit: `646ee8847d9de41d4870b8b04e18d7854f7e7a55`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- octavePackages.geometry
- octavePackages.gsl
- octavePackages.mapping

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- octavePackages.geometry
- octavePackages.gsl
- octavePackages.mapping

---
### `x86_64-darwin`

  :x: 3 packages failed to build:

- octavePackages.geometry
- octavePackages.gsl
- octavePackages.mapping

---
### `aarch64-darwin`

  :x: 3 packages failed to build:

- octavePackages.geometry
- octavePackages.gsl
- octavePackages.mapping

---

Error logs: `x86_64-darwin`

octavePackages.gsl
<pre>   32 | #define ISREAL(x) ((x).is_real_type ())
      |                    ~~~ ^
gsl_sf.cc:1782:11: error: no member named &#x27;is_real_type&#x27; in &#x27;octave_value&#x27;
 1782 |     if (! ISREAL(args(i)))
      |           ^~~~~~~~~~~~~~~
gsl_sf.cc:32:24: note: expanded from macro &#x27;ISREAL&#x27;
   32 | #define ISREAL(x) ((x).is_real_type ())
      |                    ~~~ ^
fatal error: too many errors emitted, stopping now [-ferror-limit=]
20 errors generated.
make: *** [Makefile:29: gsl_sf.oct] Error 1
make: Entering directory &#x27;/nix/store/rnn0nx4l174ga1bz9nx1pilb011wapj4-octave-11.1.0-gsl-2.1.1/gsl-2.1.1/src&#x27;
/nix/store/lf3cpmss6hk2wis4rkn0vbf73mfc6x15-octave-11.1.0/bin/mkoctfile-11.1.0  gsl_sf.cc -lgsl
make: Leaving directory &#x27;/nix/store/rnn0nx4l174ga1bz9nx1pilb011wapj4-octave-11.1.0-gsl-2.1.1/gsl-2.1.1/src&#x27;

error: pkg: error running &#x27;make&#x27; for the gsl package
error: called from
    configure_make at line 121 column 9
    build at line 79 column 7
    pkg at line 817 column 7</pre>

---

Error logs: `aarch64-darwin`

octavePackages.gsl
<pre>   32 | #define ISREAL(x) ((x).is_real_type ())
      |                    ~~~ ^
gsl_sf.cc:1782:11: error: no member named &#x27;is_real_type&#x27; in &#x27;octave_value&#x27;
 1782 |     if (! ISREAL(args(i)))
      |           ^~~~~~~~~~~~~~~
gsl_sf.cc:32:24: note: expanded from macro &#x27;ISREAL&#x27;
   32 | #define ISREAL(x) ((x).is_real_type ())
      |                    ~~~ ^
fatal error: too many errors emitted, stopping now [-ferror-limit=]
20 errors generated.
make: *** [Makefile:29: gsl_sf.oct] Error 1
make: Entering directory &#x27;/nix/store/n8bc9c4pnq4g80yz25xhml40w17cn8q9-octave-11.1.0-gsl-2.1.1/gsl-2.1.1/src&#x27;
/nix/store/1a074igyhffnicgd6y83n4j47zh9iwfj-octave-11.1.0/bin/mkoctfile-11.1.0  gsl_sf.cc -lgsl
make: Leaving directory &#x27;/nix/store/n8bc9c4pnq4g80yz25xhml40w17cn8q9-octave-11.1.0-gsl-2.1.1/gsl-2.1.1/src&#x27;

error: pkg: error running &#x27;make&#x27; for the gsl package
error: called from
    configure_make at line 121 column 9
    build at line 79 column 7
    pkg at line 817 column 7</pre>
