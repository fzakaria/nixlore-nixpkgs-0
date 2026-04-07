From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flutter{,338,332,329}: `flutter create ...` uses severely outdated Gradle Wrapper
Date: Tue, 07 Apr 2026 21:24:44 +0000
Message-ID: <507712.c4202292838@nixpkgs.nixlore.dev>
In-Reply-To: <507712@nixpkgs.nixlore.dev>
References: <507712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507712#issuecomment-4202292838
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

need 
```
rm -f bin/cache/artifacts/gradle_wrapper/gradle/wrapper/gradle-wrapper.properties
rm -f bin/cache/artifacts/gradle_wrapper/NOTICE
```
https://github.com/flutter/flutter/blob/db50e20168db8fee486b9abf32fc912de3bc5b6a/packages/flutter_tools/lib/src/flutter_cache.dart#L533
