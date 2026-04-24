From: "wishstudio" <wishstudio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ssh-agent-switcher: hydra integration test failure
Date: Fri, 24 Apr 2026 09:25:58 +0000
Message-ID: <513032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513032
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

One test does not work on hydra.
https://hydra.nixos.org/job/nixos/unstable/nixpkgs.ssh-agent-switcher.x86_64-linux


### Steps to reproduce

Works locally but build fails in hydra.

### Expected behaviour

Builds in hydra.

### Screenshots

_No response_

### Relevant log output

```console
inttest: I: Testing integration_openssh_10_1__list_identities...
Running checked command: ssh-add -l
Expected exit code 1 != actual exit code 2
stderr: Error connecting to agent: No such file or directory
inttest: W: Delayed failure: Check of 'ssh-add -l' failed; see stdout for details
Expected regexp 'opened.*/tmp/tmp.crpnkov8F2/.ssh/agent/zzz.sshd.aaa' not found in switcher.log:
ssh-agent-switcher: INFO: Running in the foreground: ignoring --log-file and --pid-file
ssh-agent-switcher: DEBUG: Entering main loop
inttest: W: Delayed failure: Failed to validate contents of file switcher.log
Expected regexp 'Closing client connection' not found in switcher.log:
ssh-agent-switcher: INFO: Running in the foreground: ignoring --log-file and --pid-file
ssh-agent-switcher: DEBUG: Entering main loop
inttest: W: Delayed failure: Failed to validate contents of file switcher.log
Agent pid 1724
inttest: W: Testing integration_openssh_10_1__list_identities... FAILED (3 delayed failures)
```

### Additional context

_No response_

### System metadata

N/A

### Notify maintainers

@jmmv 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/513032
