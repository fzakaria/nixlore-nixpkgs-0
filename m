From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3.13-extract-msg
Date: Thu, 01 Jan 2026 16:13:46 +0000
Message-ID: <475942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475942
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

services.open-webui.enable = true;
failed for nixpkgs/master, nixpkgs-unstable, nixos-unstable

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output
```console
error: Cannot build '/nix/store/jqq0qflblik09n08jmyykypsxgbwg56y-python3.13-extract-msg-0.55.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/0xnlzdd9689nqjd2z70zi9q8mqgq6arv-python3.13-extract-msg-0.55.0
         /nix/store/q5h0mmi0p3vlpqz0sw8z388hy6g3g4mw-python3.13-extract-msg-0.55.0-dist
       Last 25 log lines:
       > adding 'extract_msg/structures/recurrence_pattern.py'
       > adding 'extract_msg/structures/report_tag.py'
       > adding 'extract_msg/structures/system_time.py'
       > adding 'extract_msg/structures/time_zone_definition.py'
       > adding 'extract_msg/structures/time_zone_struct.py'
       > adding 'extract_msg/structures/toc_entry.py'
       > adding 'extract_msg/structures/tz_rule.py'
       > adding 'extract_msg-0.55.0.dist-info/licenses/LICENSE.txt'
       > adding 'extract_msg-0.55.0.dist-info/METADATA'
       > adding 'extract_msg-0.55.0.dist-info/WHEEL'
       > adding 'extract_msg-0.55.0.dist-info/entry_points.txt'
       > adding 'extract_msg-0.55.0.dist-info/top_level.txt'
       > adding 'extract_msg-0.55.0.dist-info/RECORD'
       > removing build/bdist.linux-x86_64/wheel
       > Successfully built extract_msg-0.55.0-py3-none-any.whl
       > Finished creating a wheel...
       > /build/source/dist /build/source
       > Unpacking to: unpacked/extract_msg-0.55.0...OK
       > Repacking wheel as ./extract_msg-0.55.0-py3-none-any.whl...OK
       > /build/source
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for extract_msg-0.55.0-py3-none-any.whl
       >   - beautifulsoup4<4.14,>=4.11.1 not satisfied by version 4.14.3
       For full logs, run:
         nix log /nix/store/jqq0qflblik09n08jmyykypsxgbwg56y-python3.13-extract-msg-0.55.0.drv
```
### Additional context

_No response_

### System metadata

[spiage@i9:~/repos/nixos-config]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.63, NixOS, 25.11 (Xantusia), 25.11.20251229.89dbf01`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/rv4z0vd7v0pkadinxd1c1xmd4b850ldr-source`

### Notify maintainers

@fabaff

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
GitHub: https://github.com/NixOS/nixpkgs/issues/475942
