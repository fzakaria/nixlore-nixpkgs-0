From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Outdated Documentation: music-assistant
Date: Wed, 21 Jan 2026 16:46:46 +0000
Message-ID: <482345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482345
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the problem

Music-Assistant currently `throw`s if airplay is included as a provider, with a message about libraop and its dependency on OpenSSL 1.1: <https://github.com/NixOS/nixpkgs/blob/a895ec2c048eba3bceab06d5dfee5026a6b1c875/pkgs/by-name/mu/music-assistant/package.nix#L46>, (among other concerns). However, its OpenSSL dependency was updated to v3 [a few months ago](
https://github.com/music-assistant/libraop/pull/2)

### Proposed solution

I'd happily work on a PR towards libraop and AirPlay support if that would be acceptable (given the other concerns e.g. static linking). Otherwise it may be helpful to update the error message.

### Notify maintainers

@mweinelt
@emilylange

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
GitHub: https://github.com/NixOS/nixpkgs/issues/482345
