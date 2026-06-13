From: "DPDmancul" <DPDmancul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/gcr-ssh-agent: fix env SSH_AUTH_SOCK
Date: Sat, 13 Jun 2026 21:08:12 +0000
Message-ID: <531473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531473
X-GitHub-Login: DPDmancul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `SSH_AUTH_SOCK` environment variable was not set, and so the ssh agent was not invoked when needed.

This fix is inspired by [nixos/modules/programs/ssh.nix (line 400)](https://github.com/NixOS/nixpkgs/blob/a0374025a863d007d98e3297f6aa46cc3141c2f0/nixos/modules/programs/ssh.nix#L400).

## Things done

Not applicable steps are crossed out.

- [X] changes are backward compatible
- [ ] ~~removed options are declared with `mkRemovedOptionModule`~~
- [ ] ~~changes that are not backward compatible are documented in release notes~~
- [x] module tests succeed on x86_64-linux
- [ ] ~~options types are appropriate~~
- [ ] ~~options description is set~~
- [ ] ~~options example is provided~~
- [ ] ~~documentation affected by the changes is updated~~

---
GitHub: https://github.com/NixOS/nixpkgs/pull/531473
base-commit: d788c73c0f412c477ce143f5e85f6b37145cc624
