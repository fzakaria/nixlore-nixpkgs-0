From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feedbackd: 0.8.5 -> 0.8.9
Date: Thu, 11 Jun 2026 02:18:04 +0000
Message-ID: <505842.c4676586451@nixpkgs.nixlore.dev>
In-Reply-To: <505842@nixpkgs.nixlore.dev>
References: <505842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505842#issuecomment-4676586451
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 505842`
Commit: `0790cda9c44d09709f7802afe87c3b840e7825bf`

---
### `x86_64-linux`

  :white_check_mark: 10 packages built:

- calls
- feedbackd
- feedbackd-device-themes
- highscore
- highscore-unwrapped
- megapixels
- phosh
- phosh-mobile-settings
- squeekboard
- stevia

---

Ran `nixosTests.phosh`, and the DBus service at least starts without any signs of crashing.
```
phone # [   35.340357] systemd[1257]: Created slice Slice /app/dbus-:1.2-org.sigxcpu.Feedback.
phone # [   35.366089] systemd[1257]: Started dbus-:1.2-org.sigxcpu.Feedback@0.service.
```
This is approved by one of the package's maintainers, so I'll go ahead and hit merge on this.
