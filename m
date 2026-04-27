From: "PeDro0210" <PeDro0210@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgsi686Linux.openldap: test checks won't let it compile on x86_64
Date: Mon, 27 Apr 2026 17:30:47 +0000
Message-ID: <514113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514113
X-GitHub-Login: PeDro0210
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

I just tried rebuilding my system and for some reason openldap wouldn't compile

### Steps to reproduce

trying to build the package from the latest openldap

### Expected behaviour

the test passing without an issue

### Screenshots

_No response_

### Relevant log output

```console
error: Cannot build '/nix/store/r6kxpsfcvfkcnipf5qdsmszdp1hqrcrb-openldap-2.6.13.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/df6x0vhbsmdcd04d9adg0k709mik8jpf-openldap-2.6.13
         /nix/store/p7cqv1kjps759wwzzl5w1hphlnjk49yf-openldap-2.6.13-dev
         /nix/store/pr2xhznkl6xj03n2aiy2xydc9m15acmp-openldap-2.6.13-devdoc
         /nix/store/pxh2x9mx7zk0wcvywhj4j9nw6gvi9129-openldap-2.6.13-man
       Last 25 log lines:
       > Using ldapsearch to check that consumer slapd is running...
       > Using ldapadd to populate the provider directory...
       > Waiting 7 seconds for syncrepl to receive changes...
       > Using ldapmodify to modify provider directory...
       > Waiting 7 seconds for syncrepl to receive changes...
       > Performing modrdn alone on the provider...
       > Waiting 7 seconds for syncrepl to receive changes...
       > Performing modify alone on the provider...
       > Waiting 7 seconds for syncrepl to receive changes...
       > Performing larger modify on the provider...
       > Waiting 7 seconds for syncrepl to receive changes...
       > Try updating the consumer slapd...
       > Using ldapsearch to read all the entries from the provider...
       > Using ldapsearch to read all the entries from the consumer...
       > Filtering provider results...
       > Filtering consumer results...
       > Comparing retrieved entries from provider and consumer...
       > test failed - provider and consumer databases differ
       > >>>>> 00:01:33 Failed   test017-syncreplication-refresh for mdb after 37 seconds
       > (exit 1)
       > make[2]: *** [Makefile:319: mdb-yes] Error 1
       > make[2]: Leaving directory '/build/openldap-2.6.13/tests'
       > make[1]: *** [Makefile:286: test] Error 2
       > make[1]: Leaving directory '/build/openldap-2.6.13/tests'
       > make: *** [Makefile:297: test] Error 2
       For full logs, run:
         nix log /nix/store/r6kxpsfcvfkcnipf5qdsmszdp1hqrcrb-openldap-2.6.13.drv
error: Cannot build '/nix/store/0fb187kq0s0x2mg5rldvz4k0dqvfgz9x-lutris-0.5.22-fhsenv-rootfs.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/yj7pc41pi37mbvxhnximlamf9g6j509k-lutris-0.5.22-fhsenv-rootfs
error: Build failed due to failed dependency
error: Cannot build '/nix/store/kd9p6zxvddwhi713p8dkvsmmw1wyzb2y-lutris-0.5.22-bwrap.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/6hny164fxvgrybykg79rvzd85nny0wgh-lutris-0.5.22-bwrap
error: Build failed due to failed dependency
error: Cannot build '/nix/store/na7h8xkirvg9cb4jly8147m0vqqn8cm2-lutris-0.5.22.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/s0swz85bibn9gy81ssdyk6cvm5zrw182-lutris-0.5.22
error: Build failed due to failed dependency
error: Cannot build '/nix/store/i9dr4d60x624adl25vsqbh73bxf2cpcy-lutris-0.5.22_fish-completions.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/w043k1la3ziw4d8cj9d5ljzxic7zcbvi-lutris-0.5.22_fish-completions
error: Cannot build '/nix/store/v67qsngswzdiph5g56jasln06sb8ry6r-man-paths.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/smcr4m0g6xfmfn89449fvm85pk5mdr32-man-paths
error: Cannot build '/nix/store/j69r584av62xmqgd02iy760vgia33bfh-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/r69yr4qd195nljvjzadyngpvkd0b3c02-system-path
error: Build failed due to failed dependency
error: Build failed due to failed dependency
error: Build failed due to failed dependency
error: Cannot build '/nix/store/lsx53lbpw213lbnjhlwhxs6xzr0ih48z-X-Restart-Triggers-polkit.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/1223bq47akg8hhcnzni53rcakb1vq2ws-X-Restart-Triggers-polkit
error: Cannot build '/nix/store/94ym5hs9mwzxm57bn0bb0r08gz4mmzlz-dbus-1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/4irnzsklg0633c1ccrnpahj9h1nf3fsv-dbus-1
error: Cannot build '/nix/store/kk47pgr210mzw6bfbcz8h1sr66r43fra-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/zlpq94v9vijk92hmmwam4a40hpizg248-etc
error: Cannot build '/nix/store/i6d7x89q30r8j0hd7rpksjgirwh830g3-nixos-system-pedropc-26.05.20260422.0726a0e.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/xgd4w9v33cssx73p5sszyj9j8pfw3hzm-nixos-system-pedropc-26.05.20260422.0726a0e
error: Cannot build '/nix/store/4l273lrg5yf90cjsikc81if0gflnw4jy-system_fish-completions.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/ac50v0l9a8ra3z25s6vmmqqbzvhfibgz-system_fish-completions
error: Cannot build '/nix/store/3cqpxx4wvfawcqmsd8vq1m90s5cr4bcz-unit-script-mandb-start.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/zmhzck1h4mnh6qblxm45m3jbifjdn73s-unit-script-mandb-start
error: Build failed due to failed dependency
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/home/pedro0210/Nix-Config#nixosConfigurations."pedropc".config.system.build.toplevel' --no-link --impure' returned non-zero exit status 1.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.22, NixOS, 26.05 (Yarara), 26.05.20260414.4bd9165`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.6`
 - channels(root): `"nixos-25.05, nixos-unstable"`
 - nixpkgs: `/nix/store/0d1kf07ph2ply64i1y247f9q2an9cw00-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/514113
