From: "agersant" <agersant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gpu-screen-recorder-gtk: cannot record, `kms server died or never started`
Date: Wed, 18 Mar 2026 06:20:38 +0000
Message-ID: <500936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500936
X-GitHub-Login: agersant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When attempting to record video with gpu-screen-recorder-gtk, the application crashes and no video is recorded. I was using this program successfully with X11/Budgie desktop not too long ago. I am now using Wayland/Cosmic desktop - not sure if the issue is related or not.



### Steps to reproduce

- Run `gpu-screen-recorder-gtk`
- Click `Record`
- Click `Start recording`
- Program crashes

### Expected behaviour

Video is recorded and program does not terminate abruptly.

### Screenshots

_No response_

### Relevant log output

```console
gsr error: failed to initialize global shortcuts
info: running command: gpu-screen-recorder -w DP-2 -c mp4 -k auto -ac opus -f 60 -cursor no -restore-portal-session yes -cr limited -encoder gpu -o /home/agersant//Video_2026-03-17_23-07-00.mp4 -q very_high -a device:default_output
gsr info: gsr_kms_client_init: gsr-kms-server is not installed in the same directory as gpu-screen-recorder (/nix/store/i3fib31s6zni3yk7y33h0v62id2cvarm-gpu-screen-recorder-5.12.5/bin/.wrapped/gsr-kms-server not found), looking for gsr-kms-server in PATH instead
gsr info: gsr_kms_client_init: setting up connection to /nix/store/i3fib31s6zni3yk7y33h0v62id2cvarm-gpu-screen-recorder-5.12.5/bin/gsr-kms-server
gsr info: gsr_kms_client_init: gsr-kms-server is missing sys_admin cap and will require root authentication. To bypass this automatically, run: sudo setcap cap_sys_admin+ep '/nix/store/i3fib31s6zni3yk7y33h0v62id2cvarm-gpu-screen-recorder-5.12.5/bin/gsr-kms-server'
gsr info: gsr_kms_client_init: waiting for server to connect
The value for the SHELL variable was not found in the /etc/shells file

This incident has been reported.
gsr error: gsr_kms_client_init: kms server died or never started, exit code: 127
Notification: title: GPU Screen Recorder, body: Failed to save video. Either your graphics card doesn't support GPU Screen Recorder with the settings you used or you don't have enough disk space to record a video. Start this GPU Screen Recorder GUI application from the terminal to see more information when this failure happens
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.18, NixOS, 26.05 (Yarara), 26.05.20260316.5b2c2d8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/cncbwybi5fswwjkg9c76cgwm0bh6wsr9-source`

### Notify maintainers

@babbaj 
@js6pak 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/500936
