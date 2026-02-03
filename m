From: "mochienya" <mochienya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing Documentation: intel-npu-driver
Date: Tue, 03 Feb 2026 01:38:01 +0000
Message-ID: <486459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486459
X-GitHub-Login: mochienya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the problem

There is no mention of the fact that [the `intel-npu-driver` module](https://github.com/NixOS/nixpkgs/blob/cb369ef2efd432b3cdf8622b0ffc0a97a02f3137/nixos/modules/hardware/cpu/intel-npu.nix) is implicitly included in your config through the perl activation script.

https://github.com/NixOS/nixpkgs/blob/cddf5bde70fbf1dfe75aedb684277d66d1ab53a1/nixos/modules/installer/tools/nixos-generate-config.pl#L208-L216

I just spent an hour following a long cookie trail of issues regarding the corresponding package after adding it to `hardware.firmware` caused my build to fail.

### Proposed solution

```markdown

```

### Notify maintainers

@pseudocc 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this request is not already implemented in the latest [NixOS](https://nixos.org/manual/nixos/unstable/) or [Nixpkgs](https://nixos.org/manual/nixpkgs/unstable/) manuals.
- [x] I assert that this is not a [duplicate of an existing documentation issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%229.needs%3A+documentation%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/486459
