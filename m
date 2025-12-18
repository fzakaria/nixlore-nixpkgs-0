From: "cloudlena" <cloudlena@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: copilot-cli: Incorrect installation
Date: Thu, 18 Dec 2025 12:11:51 +0000
Message-ID: <471997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471997
X-GitHub-Login: cloudlena
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

With the `copilot-cli` package installed, when running `copilot init`, I get the error described in https://github.com/aws/copilot-cli/issues/3250. The answer they are giving there, is that the CLI was installed incorrectly. I guess, we also do something incorrect when installing via Nix.

When I install the `copilot-cli` manually, as explained in https://aws.github.io/copilot-cli/docs/getting-started/install/, it works correctly.

### Steps to reproduce

Follow https://aws.github.io/copilot-cli/docs/getting-started/first-app-tutorial/

Set AWS credentials

```shell
$ git clone https://github.com/aws-samples/aws-copilot-sample-service example
$ cd example
$ copilot init
```

### Expected behaviour

I expect the installation to match the correct one from Homebrew and that this error doesn't occur.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```txt
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.62, NixOS, 26.05 (Yarara), 26.05.20251215.1306659`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - nixpkgs: `/nix/store/nv0f6mcdixfwhjqxnnrk3iwfvkgbrxjl-source`
```

### Notify maintainers

@jiegec

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/471997
