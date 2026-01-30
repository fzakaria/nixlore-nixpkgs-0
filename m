From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inetutils: split info & man outputs
Date: Fri, 30 Jan 2026 18:49:22 +0000
Message-ID: <485337.c3825157918@nixpkgs.nixlore.dev>
In-Reply-To: <485337@nixpkgs.nixlore.dev>
References: <485337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485337#issuecomment-3825157918
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 485337 -p inetutils`
Commit: [`5b1d3bccf749767cf1d57b5f8c5a2f3d6d0ebf8c`](https://github.com/NixOS/nixpkgs/commit/5b1d3bccf749767cf1d57b5f8c5a2f3d6d0ebf8c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5b1d3bccf749767cf1d57b5f8c5a2f3d6d0ebf8c..pull/485337/head))
Merge: [`a065f4406416cef5a445d04e3714e3c7c1104094`](https://github.com/NixOS/nixpkgs/commit/a065f4406416cef5a445d04e3714e3c7c1104094)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/21523437567

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- inetutils
- inetutils.apparmor (inetutils.apparmor.apparmor, inetutils.apparmor.info, inetutils.apparmor.man)
- inetutils.info (inetutils.info.apparmor, inetutils.info.info, inetutils.info.man)
- inetutils.man (inetutils.man.apparmor, inetutils.man.info, inetutils.man.man)

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- inetutils
- inetutils.apparmor (inetutils.apparmor.apparmor, inetutils.apparmor.info, inetutils.apparmor.man)
- inetutils.info (inetutils.info.apparmor, inetutils.info.info, inetutils.info.man)
- inetutils.man (inetutils.man.apparmor, inetutils.man.info, inetutils.man.man)

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- inetutils
- inetutils.apparmor (inetutils.apparmor.apparmor, inetutils.apparmor.info, inetutils.apparmor.man)
- inetutils.info (inetutils.info.apparmor, inetutils.info.info, inetutils.info.man)
- inetutils.man (inetutils.man.apparmor, inetutils.man.info, inetutils.man.man)

---

Error logs: `x86_64-darwin`

inetutils
<pre>      |                                       ^
./error.h:506:39: note: expanded from macro &#x27;error&#x27;
  506 |       __gl_error_call (error, status, __VA_ARGS__)
      |                                       ^
./error.h:446:51: note: expanded from macro &#x27;__gl_error_call&#x27;
  446 |          __gl_error_call1 (function, __errstatus, __VA_ARGS__); \
      |                                                   ^
./error.h:431:26: note: expanded from macro &#x27;__gl_error_call1&#x27;
  431 |     ((function) (status, __VA_ARGS__), \
      |                          ^
4 errors generated.
make[4]: *** [Makefile:6332: libgnu_a-openat-die.o] Error 1
make[4]: Leaving directory &#x27;/nix/build/nix-5443-3426082532/inetutils-2.7/lib&#x27;
make[3]: *** [Makefile:8385: all-recursive] Error 1
make[3]: Leaving directory &#x27;/nix/build/nix-5443-3426082532/inetutils-2.7/lib&#x27;
make[2]: *** [Makefile:3747: all] Error 2
make[2]: Leaving directory &#x27;/nix/build/nix-5443-3426082532/inetutils-2.7/lib&#x27;
make[1]: *** [Makefile:2630: all-recursive] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-5443-3426082532/inetutils-2.7&#x27;
make: *** [Makefile:2567: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- inetutils
- inetutils.apparmor (inetutils.apparmor.apparmor, inetutils.apparmor.info, inetutils.apparmor.man)
- inetutils.info (inetutils.info.apparmor, inetutils.info.info, inetutils.info.man)
- inetutils.man (inetutils.man.apparmor, inetutils.man.info, inetutils.man.man)

---

Error logs: `aarch64-darwin`

inetutils
<pre>      |                                       ^
./error.h:506:39: note: expanded from macro &#x27;error&#x27;
  506 |       __gl_error_call (error, status, __VA_ARGS__)
      |                                       ^
./error.h:446:51: note: expanded from macro &#x27;__gl_error_call&#x27;
  446 |          __gl_error_call1 (function, __errstatus, __VA_ARGS__); \
      |                                                   ^
./error.h:431:26: note: expanded from macro &#x27;__gl_error_call1&#x27;
  431 |     ((function) (status, __VA_ARGS__), \
      |                          ^
4 errors generated.
make[4]: *** [Makefile:6332: libgnu_a-openat-die.o] Error 1
make[4]: Leaving directory &#x27;/nix/build/nix-10228-57807547/inetutils-2.7/lib&#x27;
make[3]: *** [Makefile:8385: all-recursive] Error 1
make[3]: Leaving directory &#x27;/nix/build/nix-10228-57807547/inetutils-2.7/lib&#x27;
make[2]: *** [Makefile:3747: all] Error 2
make[2]: Leaving directory &#x27;/nix/build/nix-10228-57807547/inetutils-2.7/lib&#x27;
make[1]: *** [Makefile:2630: all-recursive] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-10228-57807547/inetutils-2.7&#x27;
make: *** [Makefile:2567: all] Error 2</pre>
