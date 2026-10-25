From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: atuin (aarch64-linux)
Date: Sun, 25 Oct 2026 08:49:25 +0000
Message-ID: <578686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578686
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

`nix build nixpkgs/901c54c08bdc20e00c2b3c73716b97497b1b3c74#atuin`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/350552216#tabs-summary

### Relevant log output

```console
thread 'continuing_in_another_agent_carries_the_conversation::case_3_codex_to_claude' (81747) panicked at crates/atuin/tests/common/ai.rs:85:25:
timed out waiting for session 01a16d07-339d-77a2-9c31-bdce013c7de5 to say [
    "please look into w01a16d07339d77a29c31bdc44e5843b0",
    "all done with w01a16d07339d77a29c31bdc8ddf67695",
    "please look into w01a16d07339d77a29c31bdc9928dd2ee",
    "all done with w01a16d07339d77a29c31bdcd392c4f9f",
]: it says [
    "[not captured: took too long to redact]",
    "all done with w01a16d07339d77a29c31bdc8ddf67695",
    "please look into w01a16d07339d77a29c31bdc9928dd2ee",
    "all done with w01a16d07339d77a29c31bdcd392c4f9f",
]

[...]

failures:
    a_copy_behind_another_machine_catches_up_as_it_resumes::agent_1_Agent__Claude
    a_copy_behind_another_machine_catches_up_as_it_resumes::agent_2_Agent__Codex
    capture_starts_when_the_config_turns_it_on
    continuing_a_diverged_session_carries_one_branch::case_1_claude_to_codex
    continuing_a_diverged_session_carries_one_branch::case_3_pi_to_codex
    continuing_in_another_agent_carries_the_conversation::case_3_codex_to_claude

test result: FAILED. 47 passed; 6 failed; 0 ignored; 0 measured; 1 filtered out; finished in 221.37s
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.18.34, NixOS, 26.11 (Zokor), 26.11.20261020.02c087f-patched`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.96.0
System type: aarch64-linux
Additional system types: 
Features: signed-caches, gc
System configuration file: /etc/nix/nix.conf
User configuration files: /home/gep/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/gep/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/gep/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/gep/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/qalfqaz740hacsanl72pqlqgljvfsai1-lix-2.96.0/share`
 - nixpkgs: `/nix/store/ym851fj4wz3hw2xjnqkfzlawhnypzab9-nixpkgs-20261020.02c087f-patched`


### Notify maintainers

@SuperSandro2000 @Sciencentistguy @0x4A6F  @r-vdp

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/578686
