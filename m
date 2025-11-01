From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome-frog: TypeError
Date: Sat, 01 Nov 2025 12:56:55 +0000
Message-ID: <457538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457538
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When I click open image or paste image I get TypeError error

 

### Steps to reproduce

install gnome-frog
Click open image/paste image

### Expected behaviour

No error

### Screenshots

_No response_

### Relevant log output

```console
File "/nix/store/zj0x0yqj49rxkanxfwqyk3smal00y9af-gnome-frog-1.6.0/lib/python3.13/site-packages/frog/services/telemetry.py", line 56, in capture
    self.posthog.capture(self.installation_id, event, props)
    ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
TypeError: Client.capture() takes 2 positional arguments but 4 were given
Traceback (most recent call last):
  File "/nix/store/zj0x0yqj49rxkanxfwqyk3smal00y9af-gnome-frog-1.6.0/lib/python3.13/site-packages/frog/main.py", line 213, in open_image
    telemetry.capture('open_image activated')
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/zj0x0yqj49rxkanxfwqyk3smal00y9af-gnome-frog-1.6.0/lib/python3.13/site-packages/frog/services/telemetry.py", line 56, in capture
    self.posthog.capture(self.installation_id, event, props)
    ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
TypeError: Client.capture() takes 2 positional arguments but 4 were given
Traceback (most recent call last):
  File "/nix/store/zj0x0yqj49rxkanxfwqyk3smal00y9af-gnome-frog-1.6.0/lib/python3.13/site-packages/frog/main.py", line 213, in open_image
    telemetry.capture('open_image activated')
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/zj0x0yqj49rxkanxfwqyk3smal00y9af-gnome-frog-1.6.0/lib/python3.13/site-packages/frog/services/telemetry.py", line 56, in capture
    self.posthog.capture(self.installation_id, event, props)
    ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
TypeError: Client.capture() takes 2 positional arguments but 4 were given
Traceback (most recent call last):
  File "/nix/store/zj0x0yqj49rxkanxfwqyk3smal00y9af-gnome-frog-1.6.0/lib/python3.13/site-packages/frog/main.py", line 213, in open_image
    telemetry.capture('open_image activated')
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/zj0x0yqj49rxkanxfwqyk3smal00y9af-gnome-frog-1.6.0/lib/python3.13/site-packages/frog/services/telemetry.py", line 56, in capture
    self.posthog.capture(self.installation_id, event, props)
    ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
TypeError: Client.capture() takes 2 positional arguments but 4 were given
Traceback (most recent call last):
  File "/nix/store/zj0x0yqj49rxkanxfwqyk3smal00y9af-gnome-frog-1.6.0/lib/python3.13/site-packages/frog/main.py", line 217, in on_paste_from_clipboard
    telemetry.capture('paste_from_clipboard activated')
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/zj0x0yqj49rxkanxfwqyk3smal00y9af-gnome-frog-1.6.0/lib/python3.13/site-packages/frog/services/telemetry.py", line 56, in capture
    self.posthog.capture(self.installation_id, event, props)
    ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
TypeError: Client.capture() takes 2 positional arguments but 4 were given
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.5-cachyos, NixOS, 25.11 (Xantusia), 25.11.20251031.2fb006b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/xjjq52iwslhz6lbc621a31v0nfdhr5ks-source`



### Notify maintainers

@foo-dogsquared



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/457538
