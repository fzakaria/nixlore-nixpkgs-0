From: "axodentally" <axodentally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jadx: 1.5.0 -> 1.5.2
Date: Mon, 03 Nov 2025 16:19:16 +0000
Message-ID: <427645.c3481372739@nixpkgs.nixlore.dev>
In-Reply-To: <427645@nixpkgs.nixlore.dev>
References: <427645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427645#issuecomment-3481372739
X-GitHub-Login: axodentally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to build this, gives me:
```
error: builder for '/nix/store/hwvmfinybdfmzick2ba6z0klc794w111-jadx-1.5.2.drv' failed with exit code 1;
       last 25 log lines:
       > > Task :buildSrc:compileGroovy NO-SOURCE
       > > Task :buildSrc:classes
       > > Task :buildSrc:jar
       >
       > > Configure project :
       > jadx version: 1.5.2
       >
       > FAILURE: Build failed with an exception.
       >
       > * Where:
       > Build file '/build/source/jadx-gui/build.gradle.kts' line: 1
       >
       > * What went wrong:
       > An exception occurred applying plugin request [id: 'jadx-kotlin']
       > > Failed to apply plugin 'org.openrewrite.rewrite'.
       >    > Project#afterEvaluate(Action) on project ':jadx-gui' cannot be executed in the current context.
       >
       > * Try:
       > > Run with --stacktrace option to get the stack trace.
       > > Run with --info or --debug option to get more log output.
       > > Run with --scan to get full insights.
       > > Get more help at https://help.gradle.org.
       >
       > BUILD FAILED in 1m 6s
       > 9 actionable tasks: 9 executed
       For full logs, run:
         nix log /nix/store/hwvmfinybdfmzick2ba6z0klc794w111-jadx-1.5.2.drv
```

openrewrite got added to jadx in version 1.5.1

Maybe someone knows what to do here.
