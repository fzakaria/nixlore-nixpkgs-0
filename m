From: "SapphoSys" <SapphoSys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plezy: 1.17.0 -> 1.30.0; darwin support
Date: Sun, 05 Apr 2026 07:23:03 +0000
Message-ID: <506695.c4188450248@nixpkgs.nixlore.dev>
In-Reply-To: <506695@nixpkgs.nixlore.dev>
References: <506695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506695#issuecomment-4188450248
X-GitHub-Login: SapphoSys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to work:
https://github.com/user-attachments/assets/e0620b02-287e-4264-9e47-34850dea1963

Though closing the app gives this warning a few seconds later.
https://github.com/user-attachments/assets/0d848e9f-4692-44f4-8f2e-b91b1b25d36e
```
❯ ./result/bin/plezy
[MpvPlayerPlugin] Registered with Flutter
flutter: [I]  Plezy v1.30.0+62 (db50cb4)
flutter: [I]  GamepadService: Starting on macos
flutter: [I]  GamepadService: Found 0 gamepad(s)
flutter: [I]  GamepadService: Listening for gamepad events
note: appStartMeasurement not available on this platform
../../../flutter/third_party/dart/runtime/vm/runtime_entry.cc: 5104: error: GetFfiCallbackMetadata called after shutdown 0x1234419d0
[1]    86148 abort      ./result/bin/plezy```
