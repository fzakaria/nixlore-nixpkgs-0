From: "Merikei" <Merikei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_chameleonultragui:_1.3_=E2=86=92_1.3-stableish-?= =?utf-8?q?2026-09-23,_add_maintainer?=
Date: Mon, 28 Sep 2026 12:13:17 +0000
Message-ID: <567697.c5869606990@nixpkgs.nixlore.dev>
In-Reply-To: <567697@nixpkgs.nixlore.dev>
References: <567697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567697#issuecomment-5869606990
X-GitHub-Login: Merikei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for the quick reviews both! 💜

> please keep it `unstable` 😅

I prefer it really fun and this is showing as a non-blocking comment, but happy(ish) 😅 to make that change if it's intended as blocking?

If so, I think I'm supposed to add a new commit with all changes and `push --force`, keeping this PR to 1 commit? (and obviously update the PR title)

Come to think of it, I can add a `longDescription` and put the info in there
```
longDescription = ''
  This version follows the `main` branch which is considered “stable ish” by the project.
  Chameleon Ultra is HF (Mifare, NFC) and LF RFID hardware that can read, write, emulate cards, and communicates over USB and Bluetooth.
''
```
