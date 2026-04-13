From: "Krutonium" <Krutonium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/anubis: No way to set challenge type
Date: Mon, 13 Apr 2026 17:08:25 +0000
Message-ID: <509630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509630
X-GitHub-Login: Krutonium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

There's doesn't seem to be a way to configure https://anubis.techaro.lol/docs/admin/configuration/challenges/metarefresh via the NixOS/Anubis module, unless I'm missing somthing.

### Steps to reproduce

Perhaps a [services.anubis.instances.<name>.](https://search.nixos.org/options?channel=25.11&include_modular_service_options=1&include_nixos_options=1&query=anubis).challengeType or somthing?

### Expected behaviour

I should be able to allow people not using Javascript access to the site.

### Screenshots

N/A

### Relevant log output
```console
N/A
```
### Additional context

It's a supported feature in Anubis, but I can't find any exposed way to configure said feature.

### System metadata

N/A

### Notify maintainers

@knightpp @soopyc @ryand56 @SigmaSquadron @Defelo
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/509630
