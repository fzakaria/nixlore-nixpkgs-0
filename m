From: "tyalie" <tyalie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haredoc: no stdlib
Date: Fri, 11 Sep 2026 22:25:38 +0000
Message-ID: <562411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/562411
X-GitHub-Login: tyalie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Heyloo. I have the issue with haredoc, that it isn't aware of the stdlib.

### Steps to reproduce

1. install haredoc (e.g. `nix-shell -p haredoc`)
2. do `haredoc io::error`

### Expected behaviour

Should show doc for io::error, instead shows `Could not find io::error`

### Additional context

I was able to fix it in my `shell.nix`, by exporting `HAREPATH = "${pkgs.hare}/src/hare/stdlib"` and it works afterwards. So assume that something in the build process is aloof to link haredoc with the stdlib path.

### System metadata

copying path '/nix/store/2r4vkiiczl3wbkxzdm4947vbc5hg635x-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.48, NixOS, 26.11 (Zokor), 26.11pre1063758.e8be7818e19a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/vzmrcjaxwm4vlzfhlqd7kz1k6igjr9g8-nixos-26.05.3250.4062d36ebeae/nixos`

### Notify maintainers

@sikmir 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/562411
