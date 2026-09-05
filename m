From: "Codeleiche" <Codeleiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Odoo17: sphinx-9.1.0 not supported for interpreter python3.11
Date: Sat, 05 Sep 2026 18:15:33 +0000
Message-ID: <560281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/560281
X-GitHub-Login: Codeleiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

everything after 25.11

### Describe the bug

When trying to update my odoo17 I get this error:
`error: sphinx-9.1.0 not supported for interpreter python3.11`
maybe a downgrade to python 3.10 could help.

### Steps to reproduce

try to update odoo17 un unstable or 26.05

### Expected behaviour

It updates

### Screenshots

_No response_

### Relevant log output

```console
building the system configuration...
error:
       … while calling the 'head' builtin
         at «github:nixos/nixpkgs/801bef6abd86b91e51083066b83fb354a11fc640?narHash=sha256-hLD4l3QOGBQhkVp3mQ2lJ/YbEi99qUgKapb40KovZ88%3D»/lib/attrsets.nix:1729:13:
         1728|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1729|             head values
             |             ^
         1730|           else

       … while evaluating the attribute 'value'
         at «github:nixos/nixpkgs/801bef6abd86b91e51083066b83fb354a11fc640?narHash=sha256-hLD4l3QOGBQhkVp3mQ2lJ/YbEi99qUgKapb40KovZ88%3D»/lib/modules.nix:1148:7:
         1147|     // {
         1148|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1149|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/store/dgl0m61l12l94psyr98mlyz7r48mkjnx-source/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `warnings':

       … while evaluating definitions from `/nix/store/dgl0m61l12l94psyr98mlyz7r48mkjnx-source/nixos/modules/system/boot/systemd.nix':

       … while evaluating the option `systemd.services.odoo.serviceConfig':

       … while evaluating definitions from `/nix/store/dgl0m61l12l94psyr98mlyz7r48mkjnx-source/nixos/modules/services/finance/odoo.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: sphinx-9.1.0 not supported for interpreter python3.11
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.68, NixOS, 26.05 (Yarara), 26.05.20260204.00c21e4`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.33.1+1`
 - nixpkgs: `/nix/store/ih9vmk2a3mrk6vhmibqzji6kjc6parzp-source`

### Notify maintainers

@mkg20001 @siriobalmelli 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/560281
