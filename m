From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: element-desktop: cannot sign in
Date: Fri, 07 Aug 2026 15:26:32 +0000
Message-ID: <550217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/550217
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

I can't sign in. Clicking the sign in button and signing in on web does not sign me in.

### Steps to reproduce

1. In `element-desktop`, click continue

https://github.com/user-attachments/assets/21d1797a-0812-41b9-99c3-de89647f3bb1

2. In your web browser, click continue

https://github.com/user-attachments/assets/12fc81ab-75eb-4107-8e06-5d39e5b8c223

3. Nothing happens, except for a warning in the console.

https://github.com/user-attachments/assets/d247e75f-3b3b-4464-ae5b-06ef1dca4955
```
Prevented navigation to “https://account.matrix.org/consent/01KZED5R4TRH0PT4EX3EW55M76” due to an unknown protocol.
```
5. In your browser, click continue again.
6. Error, element desktop remains not signed in

https://github.com/user-attachments/assets/e2c92ab8-3e2d-4250-90df-178e7e77d949

https://github.com/user-attachments/assets/17fddc9c-12ed-4462-b089-6838873e1552

### Expected behaviour

I get signed in.

### Screenshots

See repro section

### Relevant log output
```console
See repro section
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 7.1.5, NixOwOS, 26.11 (Zokor), 26.11.20260730.1559d3d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/lj0fr41wwbrx2mwq2378jg8qrns7b93d-source`

### Notify maintainers

@Ma27 @NickCao @teutat3s @transcaffeine @skowalak

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/550217
