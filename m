From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutterPackages: refactor
Date: Mon, 06 Apr 2026 23:10:34 +0000
Message-ID: <500309.c4195500403@nixpkgs.nixlore.dev>
In-Reply-To: <500309@nixpkgs.nixlore.dev>
References: <500309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500309#issuecomment-4195500403
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm sorry for the damage. Could you provide the logs and the compiled project?

no worries.

I can confirm that adding touch engine.realm back fixed the issue

```
       > Running Gradle task 'assembleRelease'...
       >
       > FAILURE: Build failed with an exception.
       >
       > * Where:
       > Build file '/build/source-patched/mobile/android/app/build.gradle' line: 4
       >
       > * What went wrong:
       > An exception occurred applying plugin request [id: 'dev.flutter.flutter-gradle-plugin']
       > > Failed to apply plugin 'dev.flutter.flutter-gradle-plugin'.
       >    > /build/source-patched/mobile/flutter-sdk/bin/cache/engine.realm (No such file or directory)
       >
       > * Try:
       > > Run with --stacktrace option to get the stack trace.
       > > Run with --info or --debug option to get more log output.
       > > Run with --scan to get full insights.
       > > Get more help at https://help.gradle.org.
       >
       > BUILD FAILED in 10s
```
