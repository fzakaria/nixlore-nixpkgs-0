From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octavePackages.datatypes: 1.4.3 -> 1.5.0
Date: Fri, 02 Oct 2026 20:25:52 +0000
Message-ID: <568879.c5960899426@nixpkgs.nixlore.dev>
In-Reply-To: <568879@nixpkgs.nixlore.dev>
References: <568879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568879#issuecomment-5960899426
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 568879`
Commit: `76c579dfed8c75600bc8813420ee8ed8a1b6ba51`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- octavePackages.optim

  :white_check_mark: 4 packages built:

- octavePackages.datatypes
- octavePackages.financial
- octavePackages.ncarray
- octavePackages.statistics

---

Error logs: `x86_64-linux`

octavePackages.optim
<pre>error-helpers.cc:36:17: note: in expansion of macro &#x27;OCTAVE__EXECUTION_EXCEPTION&#x27;
   36 | c_verror (const OCTAVE__EXECUTION_EXCEPTION&amp;, const char *fmt, ...)
      |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~
error-helpers.cc: In function &#x27;void _p_error(const char*, ...)&#x27;:
config.h:65:25: error: &#x27;octave_vformat&#x27; was not declared in this scope; did you mean &#x27;octave_sort&#x27;?
   65 | #define OCTAVE__VFORMAT octave_vformat
      |                         ^~~~~~~~~~~~~~
error-helpers.cc:53:3: note: in expansion of macro &#x27;OCTAVE__VFORMAT&#x27;
   53 |   OCTAVE__VFORMAT (output_buf, fmt, args);
      |   ^~~~~~~~~~~~~~~
make: *** [Makefile:69: error-helpers.o] Error 1
make: Entering directory &#x27;/nix/store/hj1acxzmcjkdfsvn80l60vv5c1ir1anl-octave-11.3.0-optim-1.6.3/optim-1.6.3/src&#x27;
CXXFLAGS=&quot;-g -O2 -Wall -Wno-deprecated-declarations&quot; /nix/store/pbfxx4jp38wqrvb7wymdp8xkmjk4pp6f-octave-11.3.0/bin/mkoctfile-11.3.0 -c error-helpers.cc
make: Leaving directory &#x27;/nix/store/hj1acxzmcjkdfsvn80l60vv5c1ir1anl-octave-11.3.0-optim-1.6.3/optim-1.6.3/src&#x27;

error: pkg: error running &#x27;make&#x27; for the optim package
error: called from
    configure_make at line 121 column 9
    build at line 79 column 7
    pkg at line 817 column 7</pre>
