From: "shaaanuu" <shaaanuu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flutter: flutter_tester not executable in flutter 3.41.6 (nixos-unstable)
Date: Sat, 25 Apr 2026 04:05:28 +0000
Message-ID: <513259.c4317973970@nixpkgs.nixlore.dev>
In-Reply-To: <513259@nixpkgs.nixlore.dev>
References: <513259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513259#issuecomment-4317973970
X-GitHub-Login: shaaanuu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works on the 3.38.3 (Nixpkgs 25.11)

```
flutter create to_delete
Creating project to_delete...
Resolving dependencies in `to_delete`... (1.2s)
Downloading packages... 
Got dependencies in `to_delete`.
Wrote 130 files.

All done!
You can find general documentation for Flutter at: https://docs.flutter.dev/
Detailed API documentation is available at: https://api.flutter.dev/
If you prefer video documentation, consider: https://www.youtube.com/c/flutterdev

In order to run your application, type:

  $ cd to_delete
  $ flutter run

Your application code is in to_delete/lib/main.dart.
```

```
cd to_delete && flutter test
00:19 +1: All tests passed!
```

```
flutter --version
Flutter 3.38.3 • channel stable • https://github.com/flutter/flutter.git
Framework • revision nixpkgs000 () • 1970-01-01 00:00:00
Engine • revision 13e658725d ()
Tools • Dart 3.10.1 • DevTools 2.51.1
```
