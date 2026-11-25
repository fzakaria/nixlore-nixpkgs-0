From: "uzytkownik" <uzytkownik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python313Packages.gql-4.0.0: fails to build due to tests
Date: Wed, 25 Nov 2026 23:39:37 +0000
Message-ID: <593343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/593343
X-GitHub-Login: uzytkownik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

python313.gql-4.0.0: fails to build due to tests

### Steps to reproduce

Try to install python313.gql-4.0.0 for example as dependency of musicmanager

### Minimal reproducer

```nix

```

### Expected behaviour

It builds

### Screenshots

_No response_

### Relevant log output

```console
print(node_tree(document, ignore_loc=False))
    
        try:
>           assert node_tree(document, ignore_loc=False) == node_tree_result
E           AssertionError: assert 'DocumentNode...ocation 0:43>' == 'DocumentNode...ocation 0:43>'
E             
E             Skipping 53 identical leading characters in diff, use -v to show
E               de
E             +       description:
E             +         None
E                     directives:
E                       empty tuple...
E             
E             ...Full output truncated (69 lines hidden), use '-vv' to show

tests/starwars/test_dsl.py:1243: AssertionError
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.63, NixOS, 26.05 (Yarara), 26.05.20261113.f1e5c35`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/cjndb9il5365hpqnn5k8gxp4w02xybsw-source`


### Notify maintainers

@fabaff 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/593343
