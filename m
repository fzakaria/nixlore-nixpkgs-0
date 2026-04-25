From: "codebam" <codebam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: upower
Date: Sat, 25 Apr 2026 11:10:10 +0000
Message-ID: <513341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513341
X-GitHub-Login: codebam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

- build upower

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: Cannot build '/nix/store/81b0jwxwlw9nb6ik7cdppq3yrvykw9m1-upower-1.91.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/bb7jw1mfh6wa3s976a6g0fl65jn20awa-upower-1.91.1-devdoc
         /nix/store/bz8f49rsjmkazm4vmawz94lrf2n2l5iv-upower-1.91.1
         /nix/store/rb4v4jdfnvrqn35mpl251r909i9hbh0i-upower-1.91.1-installedTests
         /nix/store/ygl496ahbmalcq8j4l0633ykh4pf6sl1-upower-1.91.1-dev
       Last 25 log lines:
       > 76/91 upower:Tests.test_single_kbd_backlight                                                                    OK               5.17s
       > 77/91 upower:Tests.test_two_kbd_backlight                                                                       OK               5.26s
       > 78/91 upower:Tests.test_sibling_priority_no_overwrite                                                           OK               5.70s
       > 79/91 upower:Tests.test_multiple_batteries_one_offline_issue292                                                 OK               6.89s
       > 80/91 upower:Tests.test_remove                                                                                  OK               7.05s
       > 81/91 upower:Tests.test_macbook_uevent                                                                          OK              13.25s
       > 82/91 upower:Tests.test_unknown_battery_status_no_ac                                                            OK               6.86s
       > 83/91 upower:Tests.test_ups_no_ac                                                                               OK               3.77s
       > 84/91 upower:Tests.test_virtual_unparented_device                                                               OK               3.28s
       > 85/91 upower:Tests.test_vendor_strings                                                                          OK               3.43s
       > 86/91 upower:Tests.test_usb_joypad                                                                              OK               3.60s
       > 87/91 upower:Tests.test_ups_offline_ac                                                                          OK               3.96s
       > 88/91 upower:Tests.test_unknown_battery_status_with_ac                                                          OK               5.03s
       > 89/91 upower:Tests.test_wacom_bluetooth                                                                         OK               4.24s
       > 90/91 upower:Tests.test_wacom_dongle                                                                            OK               5.40s
       > 91/91 upower:Tests.test_prevent_sleep_until_critical_action_is_executed                                         OK              25.53s
       >
       > Summary of Failures:
       >
       > 43/91 upower:Tests.test_daemon_restart                                                                  FAIL            69.00s   exit status 1
       >
       > Ok:                90
       > Fail:              1
       >
       > Full log written to /build/source/build/meson-logs/testlog.txt
       For full logs, run:
         nix log /nix/store/81b0jwxwlw9nb6ik7cdppq3yrvykw9m1-upower-1.91.1.drv
```

### Additional context

I can't find it on hydra for unstable-small

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.14-xanmod1, NixOS, 26.05 (Yarara), 26.05.20260424.15ebe06`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.6`
 - nixpkgs: `/nix/store/ayv07sim3c30pl8j5p73880qbc6c1ssj-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/513341
