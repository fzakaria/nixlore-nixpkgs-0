From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: atopile: fail to lunch due to posthog (3.24+)
Date: Sat, 09 Aug 2025 08:18:36 +0000
Message-ID: <432205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432205
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Describe the bug
```
Traceback (most recent call last):
  File "/nix/store/n66dzf0yjm6j02ii7kjxas73nd4xmgca-python3.13-atopile-0.9.6/bin/.ato-wrapped", line 6, in <module>
    from atopile.cli.cli import main
  File "/nix/store/n66dzf0yjm6j02ii7kjxas73nd4xmgca-python3.13-atopile-0.9.6/lib/python3.13/site-packages/atopile/cli/cli.py", line 25, in <module>
    from atopile import telemetry, version
  File "/nix/store/n66dzf0yjm6j02ii7kjxas73nd4xmgca-python3.13-atopile-0.9.6/lib/python3.13/site-packages/atopile/telemetry.py", line 32, in <module>
    posthog = Posthog(
        api_key="phc_IIl9Bip0fvyIzQFaOAubMYYM2aNZcn26Y784HcTeMVt",
        host="https://us.i.posthog.com",
        sync_mode=True,
    )
TypeError: Client.__init__() got an unexpected keyword argument 'api_key'
```
This is due to https://github.com/NixOS/nixpkgs/pull/423074 which introduces breaking changes.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.3, NixOS, 25.11 (Xantusia), 25.11.20250621.4206c4c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/si3k775n94ax09w3cjgc5hr2vjs84v7m-source`

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/432205
