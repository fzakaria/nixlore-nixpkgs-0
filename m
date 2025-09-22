From: "istimaldar" <istimaldar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Module Request: nixos/rke2: add manifests deployment support
Date: Mon, 22 Sep 2025 02:16:13 +0000
Message-ID: <445117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445117
X-GitHub-Login: istimaldar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Describe the proposed module

RKE2 [supports](https://docs.rke2.io/advanced?_highlight=manifes#auto-deploying-manifests) manifests auto-deployment. Manifests are used to control built-in charts' values, like [CNI plugins](https://docs.rke2.io/networking/basic_network_options).

Would it be possible to add `services.rke2.manifests` option similar to what [we have in k3s](https://github.com/NixOS/nixpkgs/blob/e730acd83bf3bfd20fc2aba80d40e3e6f3802d29/nixos/modules/services/cluster/k3s/default.nix#L496)? Thank you.

### Additional context

_No response_

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this module does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+module+%28new%29%22) or in [NixOS Unstable](https://search.nixos.org/options?channel=unstable).
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%229.needs%3A+module+%28new%29%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/445117
