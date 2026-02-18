From: "expenses" <expenses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rgp: Can't open samples with RadeonRaytracingAnalyzer
Date: Wed, 18 Feb 2026 20:56:53 +0000
Message-ID: <491865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/491865
X-GitHub-Login: expenses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

I'm trying to open `opt/rgp/samples/sample_trace.rra` sample with RRA and I get
```Vulkan has returned a non VK_SUCCESS code.
Additional information : Failed to initialize Vulkan loader. - VkResult(-3)
```
I have a `AMD Ryzen 5 7640U w/ Radeon 760M Graphics` and ray tracing works on my laptop so that shouldn't be the problem.

### Steps to reproduce

 open the `opt/rgp/samples/sample_trace.rra` sample

### Expected behaviour

Sample should load fine

### Screenshots

https://github.com/user-attachments/assets/b84bc93d-2fe1-4a67-b523-c1d6b2802ce9

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata
```
nix-shell -p nix-info
 --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.10, NixOS, 26.05 (Yarara), 26.05.20260213.a82ccc3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/4ggd0kb8as38xa0kr730qpnsa89df0x7-source`
 ```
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
GitHub: https://github.com/NixOS/nixpkgs/issues/491865
