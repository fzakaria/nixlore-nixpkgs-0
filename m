From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] applgrid: fix Linux build
Date: Sat, 23 May 2026 01:21:10 +0000
Message-ID: <523201.c4523699115@nixpkgs.nixlore.dev>
In-Reply-To: <523201@nixpkgs.nixlore.dev>
References: <523201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523201#issuecomment-4523699115
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 523201`
Commit: [`4d6fa7f9375b93556a992cf77cdd1377bf6a07b6`](https://github.com/NixOS/nixpkgs/commit/4d6fa7f9375b93556a992cf77cdd1377bf6a07b6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4d6fa7f9375b93556a992cf77cdd1377bf6a07b6..pull/523201/head))
Merge: [`6b72b2404a55186344aea92f5b7146c9a3d162e8`](https://github.com/NixOS/nixpkgs/commit/6b72b2404a55186344aea92f5b7146c9a3d162e8)

Logs: https://github.com/samestep/nixpkgs-review-gha/actions/runs/26319511059

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- apfelgrid
- applgrid
- xfitter

---

applgrid
<pre>   65 |     (*itr++);
      |          ^~
In file included from /nix/store/0v3qqlagz7jbrlx3brdrmlp5xmrvl6dx-gfortran-15.2.0/include/c++/15.2.0/string:50,
                 from /nix/store/0v3qqlagz7jbrlx3brdrmlp5xmrvl6dx-gfortran-15.2.0/include/c++/15.2.0/bits/locale_classes.h:42,
                 from /nix/store/0v3qqlagz7jbrlx3brdrmlp5xmrvl6dx-gfortran-15.2.0/include/c++/15.2.0/bits/ios_base.h:43,
                 from /nix/store/0v3qqlagz7jbrlx3brdrmlp5xmrvl6dx-gfortran-15.2.0/include/c++/15.2.0/ios:46,
                 from /nix/store/0v3qqlagz7jbrlx3brdrmlp5xmrvl6dx-gfortran-15.2.0/include/c++/15.2.0/bits/ostream.h:43,
                 from /nix/store/0v3qqlagz7jbrlx3brdrmlp5xmrvl6dx-gfortran-15.2.0/include/c++/15.2.0/ostream:42,
                 from /nix/store/0v3qqlagz7jbrlx3brdrmlp5xmrvl6dx-gfortran-15.2.0/include/c++/15.2.0/iostream:43,
                 from integral.cxx:14:
/nix/store/0v3qqlagz7jbrlx3brdrmlp5xmrvl6dx-gfortran-15.2.0/include/c++/15.2.0/bits/stl_iterator.h:1089:7: note: declared here
 1089 |       operator*() const _GLIBCXX_NOEXCEPT
      |       ^~~~~~~~
rootcint -f TFileStringDict.cxx -c TFileString.h -I..
Error: No selection rules specified and creation of C++ module not requested: did you forget to specify a selection file or to request the creation of a C++ module?
make[2]: *** [Makefile:1030: TFileStringDict.cxx] Error 1
make[2]: Leaving directory &#x27;/build/applgrid-1.6.27/src&#x27;
make[1]: *** [Makefile:482: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/applgrid-1.6.27&#x27;
make: *** [Makefile:372: all] Error 2</pre>

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- apfelgrid
- applgrid
- xfitter

---

applgrid
<pre>   65 |     (*itr++);
      |          ^~
In file included from /nix/store/d4g9hp091ifiidavi5nkvwnb8yxmyc6k-gfortran-15.2.0/include/c++/15.2.0/string:50,
                 from /nix/store/d4g9hp091ifiidavi5nkvwnb8yxmyc6k-gfortran-15.2.0/include/c++/15.2.0/bits/locale_classes.h:42,
                 from /nix/store/d4g9hp091ifiidavi5nkvwnb8yxmyc6k-gfortran-15.2.0/include/c++/15.2.0/bits/ios_base.h:43,
                 from /nix/store/d4g9hp091ifiidavi5nkvwnb8yxmyc6k-gfortran-15.2.0/include/c++/15.2.0/ios:46,
                 from /nix/store/d4g9hp091ifiidavi5nkvwnb8yxmyc6k-gfortran-15.2.0/include/c++/15.2.0/bits/ostream.h:43,
                 from /nix/store/d4g9hp091ifiidavi5nkvwnb8yxmyc6k-gfortran-15.2.0/include/c++/15.2.0/ostream:42,
                 from /nix/store/d4g9hp091ifiidavi5nkvwnb8yxmyc6k-gfortran-15.2.0/include/c++/15.2.0/iostream:43,
                 from integral.cxx:14:
/nix/store/d4g9hp091ifiidavi5nkvwnb8yxmyc6k-gfortran-15.2.0/include/c++/15.2.0/bits/stl_iterator.h:1089:7: note: declared here
 1089 |       operator*() const _GLIBCXX_NOEXCEPT
      |       ^~~~~~~~
rootcint -f TFileStringDict.cxx -c TFileString.h -I..
Error: No selection rules specified and creation of C++ module not requested: did you forget to specify a selection file or to request the creation of a C++ module?
make[2]: *** [Makefile:1030: TFileStringDict.cxx] Error 1
make[2]: Leaving directory &#x27;/build/applgrid-1.6.27/src&#x27;
make[1]: *** [Makefile:482: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/applgrid-1.6.27&#x27;
make: *** [Makefile:372: all] Error 2</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- apfelgrid
- applgrid
- xfitter

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- apfelgrid
- applgrid
- xfitter
