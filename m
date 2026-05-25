From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter344: init at 3.44.0
Date: Mon, 25 May 2026 12:14:49 +0000
Message-ID: <522824.r4356568080@nixpkgs.nixlore.dev>
In-Reply-To: <522824@nixpkgs.nixlore.dev>
References: <522824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522824#pullrequestreview-4356568080
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for this!

Just one problem - Android is broken again... Looks like the switch to Kotlin has broken our Gradle patch.
```
[  +20 ms] FAILURE: Build failed with an exception.
[   +1 ms] * Where:
[        ] Settings file '<path>/android/settings.gradle.kts' line: 20
[        ] * What went wrong:
[        ] Error resolving plugin [id: 'dev.flutter.flutter-plugin-loader', version: '1.0.0']
[        ] > Configuring project with invalid directory
[        ]     Configuring project ':' without an existing directory is not allowed. The configured projectDirectory
'/nix/store/2kpxhvx5f1j1sdwg88zgfnr6g694jjs4-flutter-wrapped-3.44.0-sdk-links/packages/flutter_tools/gradle' does not exist, can't be written to or is not a
directory.
```
