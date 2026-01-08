From: "jfietz" <jfietz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: jackett
Date: Thu, 08 Jan 2026 17:29:00 +0000
Message-ID: <478145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478145
X-GitHub-Login: jfietz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Install `jackett-0.24.645`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/318403262/nixlog/2

### Relevant log output

```console
A test fails with 

 Passed FromUnknownTest [232 ms]
  Failed ParseDateTimeGoLangTest [34 ms]
  Error Message:
     Expected: 2024-09-14 07:00:00
  But was:  2025-09-14 07:00:00

  Stack Trace:
     at Jackett.Test.Common.Utils.DateTimeUtilTests.ParseDateTimeGoLangTest() in ./Jackett.Test/Common/Utils/DateTimeUtilTests.cs:line >

1)    at Jackett.Test.Common.Utils.DateTimeUtilTests.ParseDateTimeGoLangTest() in ./Jackett.Test/Common/Utils/DateTimeUtilTests.cs:line>
```

### Additional context

Looks like a (predicted) repeat of [371837](https://github.com/NixOS/nixpkgs/issues/371837)

### System metadata

❯ nix-shell -p nix-info --run "nix-info -m" 
 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.12-xanmod1, NixOS, 26.05 (Yarara), 26.05.20260105.9f0c42f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/0yj36irhwn225ywy1saz0gf5wr2ciz50-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/478145
