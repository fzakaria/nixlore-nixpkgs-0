From: "Noi0103" <Noi0103@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [26.05] dhcpcd: add security patches
Date: Mon, 30 Nov 2026 10:24:24 +0000
Message-ID: <594054.c7275546071@nixpkgs.nixlore.dev>
In-Reply-To: <594054@nixpkgs.nixlore.dev>
References: <594054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594054#issuecomment-7275546071
X-GitHub-Login: Noi0103
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 594054 --package networkmanager --package dhcpcd.passthru.tests.macvlan --package localsearch --package dhcpcd.passthru.tests.dhcpSimple --package dhcpcd.passthru.tests.dhcpHostname --package dhcpcd.passthru.tests.dhcpOneIf --package dhcpcd --package upower`
Commit: `fb5611240d0934f2e6c17f9bfe020640bbd92ce4`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- localsearch
- upower

  ✅ 4 tests built:

- dhcpcd.passthru.tests.macvlan
- dhcpcd.passthru.tests.dhcpSimple
- dhcpcd.passthru.tests.dhcpOneIf
- dhcpcd.passthru.tests.dhcpHostname

  ✅ 2 packages built:

- dhcpcd
- networkmanager

---

upower
<pre>87/97 upower:Tests.test_hidpp_touchpad                                                                          OK               4.80s
88/97 upower:Tests.test_macbook_uevent                                                                          OK               8.58s
89/97 upower:Tests.test_bluetooth_hidpp_mouse                                                                   OK              14.75s
90/97 upower:Tests.test_critical_action_is_ignore_and_AllowRiskyCriticalPowerAction_is_true                     OK              21.68s
91/97 upower:Tests.test_critical_action_is_suspend_and_AllowRiskyCriticalPowerAction_is_true                    OK              21.66s
92/97 upower:Tests.test_critical_action_is_ignore_and_AllowRiskyCriticalPowerAction_is_false                    OK              21.75s
93/97 upower:Tests.test_critical_action_is_suspend_and_AllowRiskyCriticalPowerAction_is_false                   OK              21.69s
94/97 upower:Tests.test_daemon_restart                                                                          OK              22.96s
95/97 upower:Tests.test_prevent_sleep_until_critical_action_is_executed                                         OK              21.73s
96/97 upower:Tests.test_critical_action_is_taken_repeatedly                                                     OK              42.63s
97/97 upower:Tests.test_battery_state_guessing                                                                  OK              67.91s

Summary of Failures:

85/97 upower:Tests.test_wacom_dongle                                                                    FAIL             2.05s   killed by signal 6 SIGABRT

Ok:                96
Fail:              1

Full log written to /build/source/build/meson-logs/testlog.txt</pre>
