From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: audio-recorder
Date: Wed, 31 Dec 2025 10:13:08 +0000
Message-ID: <475544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475544
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

use nixos-unstable-small enable global cudaSupport on nixpkgs

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

hydra search doesn't work for me. 500

### Relevant log output

```console
RNAME=\"audio-recorder\" -DPACKAGE_VERSION=\"3.3.4\" -DPACKAGE_STRING=\"Audio\ Recorder\ 3.3.4\" -DPACKAGE_BUGREPORT=\"https://bugs.launchpad.net/\~audio-rec>
gcc -DPACKAGE_NAME=\"Audio\ Recorder\" -DPACKAGE_TARNAME=\"audio-recorder\" -DPACKAGE_VERSION=\"3.3.4\" -DPACKAGE_STRING=\"Audio\ Recorder\ 3.3.4\" -DPACKAGE_BUGREPORT=\"https://bugs.launchpad.net/\~audio-rec>
gcc -DPACKAGE_NAME=\"Audio\ Recorder\" -DPACKAGE_TARNAME=\"audio-recorder\" -DPACKAGE_VERSION=\"3.3.4\" -DPACKAGE_STRING=\"Audio\ Recorder\ 3.3.4\" -DPACKAGE_BUGREPORT=\"https://bugs.launchpad.net/\~audio-rec>
gcc -DPACKAGE_NAME=\"Audio\ Recorder\" -DPACKAGE_TARNAME=\"audio-recorder\" -DPACKAGE_VERSION=\"3.3.4\" -DPACKAGE_STRING=\"Audio\ Recorder\ 3.3.4\" -DPACKAGE_BUGREPORT=\"https://bugs.launchpad.net/\~audio-rec>
gcc -DPACKAGE_NAME=\"Audio\ Recorder\" -DPACKAGE_TARNAME=\"audio-recorder\" -DPACKAGE_VERSION=\"3.3.4\" -DPACKAGE_STRING=\"Audio\ Recorder\ 3.3.4\" -DPACKAGE_BUGREPORT=\"https://bugs.launchpad.net/\~audio-rec>
gcc -DPACKAGE_NAME=\"Audio\ Recorder\" -DPACKAGE_TARNAME=\"audio-recorder\" -DPACKAGE_VERSION=\"3.3.4\" -DPACKAGE_STRING=\"Audio\ Recorder\ 3.3.4\" -DPACKAGE_BUGREPORT=\"https://bugs.launchpad.net/\~audio-rec>
gcc -DPACKAGE_NAME=\"Audio\ Recorder\" -DPACKAGE_TARNAME=\"audio-recorder\" -DPACKAGE_VERSION=\"3.3.4\" -DPACKAGE_STRING=\"Audio\ Recorder\ 3.3.4\" -DPACKAGE_BUGREPORT=\"https://bugs.launchpad.net/\~audio-rec>
gcc -DPACKAGE_NAME=\"Audio\ Recorder\" -DPACKAGE_TARNAME=\"audio-recorder\" -DPACKAGE_VERSION=\"3.3.4\" -DPACKAGE_STRING=\"Audio\ Recorder\ 3.3.4\" -DPACKAGE_BUGREPORT=\"https://bugs.launchpad.net/\~audio-rec>
gcc -DPACKAGE_NAME=\"Audio\ Recorder\" -DPACKAGE_TARNAME=\"audio-recorder\" -DPACKAGE_VERSION=\"3.3.4\" -DPACKAGE_STRING=\"Audio\ Recorder\ 3.3.4\" -DPACKAGE_BUGREPORT=\"https://bugs.launchpad.net/\~audio-rec>
settings.c: In function 'win_settings_show_dialog':
settings.c:788:24: error: too many arguments to function 'page_to_edit_pipelines'; expected 0, have 1
  788 |     GtkWidget *vbox2 = page_to_edit_pipelines(GTK_WINDOW(g_dialog));
      |                        ^~~~~~~~~~~~~~~~~~~~~~
settings.c:29:19: note: declared here
   29 | extern GtkWidget *page_to_edit_pipelines();
      |                   ^~~~~~~~~~~~~~~~~~~~~~
make[1]: *** [Makefile:480: settings.o] Error 1
make[1]: Leaving directory '/build/trunk/src'
make: *** [Makefile:441: all-recursive] Error 1
lines 97-151/151 (END)
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.2-cachyos, NixOS, 26.05 (Yarara), 26.05.20251228.c0b0e0f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - nixpkgs: `/nix/store/xzl5dhddgjxp2p18h5qpkhvlkp8128j1-source`



### Notify maintainers

@msteen



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/475544
