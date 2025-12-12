From: "Sirius902" <Sirius902@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/cosmic: missing panel icons
Date: Fri, 12 Dec 2025 04:26:46 +0000
Message-ID: <470057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470057
X-GitHub-Login: Sirius902
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Not sure if this is a COSMIC issue, NixOS COSMIC issue, or some other change in nixpkgs exactly so I figured I'd open this here. I've noticed that when upgrading from nixpkgs 418468ac9527e799809c900eda37cbff999199b6 to f61125a668a320878494449750330ca58b78c557 (which also bumped COSMIC from beta 8 to beta 9) some of my applications in the panel no longer have icons.

### Steps to reproduce

- Install either `polychromatic` from nixpkgs or my package, [gcfeederd](https://github.com/Sirius902/nixos-config/blob/28d48374f0c7897aae12085900d16f1d059b2401/pkgs/gcfeederd/package.nix), from my NixOS config repo (both have the issue).
- Build a system configuration with the above packages and COSMIC on nixpkgs 418468ac9527e799809c900eda37cbff999199b6.
- Observe that `polychromatic` and `gcfeederd` both have an icon in the panel while they are running.
- Build a system configuration with the same packages and COSMIC on nixpkgs f61125a668a320878494449750330ca58b78c557.
- Observe that `polychromatic` and `gcfeederd` are missing their icons in the panel while running and instead have an empty icon. However, they do have icons from the applications menu (click on applications in the dock).

### Expected behaviour

I would expect the behavior in the newer nixpkgs/COSMIC for panel icons to be the same as it was before in the older nixpkgs.

### Screenshots

nixpkgs 418468ac9527e799809c900eda37cbff999199b6

https://github.com/user-attachments/assets/12a99c25-a5e4-410e-b55b-f3116d3ae80a

nixpkgs f61125a668a320878494449750330ca58b78c557

https://github.com/user-attachments/assets/c6a0ce41-bc68-41ce-afd6-17653758d4bb

### Relevant log output
```console

```
### Additional context

I also tried with nixpkgs 24a49010de81ec3dd95c77942707f04b5bdab665 now that COSMIC 1.0.0 is in and it is still an issue.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.0, NixOS, 26.05 (Yarara), 26.05.20251211.24a4901`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - nixpkgs: `/nix/store/0rb75f4wyfvqkng9c1prig9llcv2yqi6-source`

### Notify maintainers

@alyssais @nyabinary @HeitorAugustoLN @Pandapip1 @a-kenji @ahoneybun @drakon64 @michaelBelsanti @thefossguy

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/470057
