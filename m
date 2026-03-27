From: "0n-s" <0n-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: kermit
Date: Fri, 27 Mar 2026 16:10:07 +0000
Message-ID: <504144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504144
X-GitHub-Login: 0n-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Build kermit.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/324245713

### Relevant log output

```console
error: Cannot build '/nix/store/6288x25p9dh7g4zmk2wd70g77wcgfa1b-kermit-9.0.302.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/ncwjjycqnm4yq33h3n8xz6ssgcgzadda-kermit-9.0.302
       Last 25 log lines:
       >  6308 | clrarray(cx) int cx; {
       >       | ^~~~~~~~
       > ckuusr.c: In function 'doeval':
       > ckuusr.c:6679:1: warning: old-style function definition [-Wold-style-definition]
       >  6679 | doeval(cx) int cx; {
       >       | ^~~~~~
       > ckuusr.c: In function 'learncmd':
       > ckuusr.c:7791:1: warning: old-style function definition [-Wold-style-definition]
       >  7791 | learncmd(s) char *s; {                  /* Record commands in learned script */
       >       | ^~~~~~~~
       > ckuusr.c: In function 'docmd':
       > ckuusr.c:7911:1: warning: old-style function definition [-Wold-style-definition]
       >  7911 | docmd(cx) int cx; {
       >       | ^~~~~
       > ckuusr.c:8275:22: error: too many arguments to function 'dosexp'; expected 0, have 1
       >  8275 |             result = dosexp(s);         /* Get result */
       >       |                      ^~~~~~ ~
       > ckuusr.c:8273:30: note: declared here
       >  8273 |             char * result, * dosexp();
       >       |                              ^~~~~~
       > make[2]: *** [makefile:985: ckuusr.o] Error 1
       > make[2]: Leaving directory '/build/src'
       > make[1]: *** [makefile:6054: linuxa] Error 2
       > make[1]: Leaving directory '/build/src'
       > make: *** [makefile:6091: linux] Error 2
       For full logs, run:
         nix log /nix/store/6288x25p9dh7g4zmk2wd70g77wcgfa1b-kermit-9.0.302.drv
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.9, NixOS, 26.05 (Yarara), 26.05pre967235.6c9a78c09ff4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/2ygmfzpa1lf00r7whc8rd4nm6zvzca26-nixos/nixos`

### Notify maintainers

@pSub

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/504144
