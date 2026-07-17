From: "mangelats-bee" <mangelats-bee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flutter: `flutter build apk` fails in a new project
Date: Fri, 17 Jul 2026 13:20:15 +0000
Message-ID: <542493.c5003702778@nixpkgs.nixlore.dev>
In-Reply-To: <542493@nixpkgs.nixlore.dev>
References: <542493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542493#issuecomment-5003702778
X-GitHub-Login: mangelats-bee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works!

I see that the idea is to use the cache directory as the project directory and linking `build.gradle.kts` and `src` instead of using the store directory (it only changes the `packages/flutter_tools/gradle/settings.gradle` patch). That makes sense.

Thank you!
