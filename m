From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flutter{,338,332,329}: `flutter create ...` uses severely outdated Gradle Wrapper
Date: Wed, 08 Apr 2026 10:22:01 +0000
Message-ID: <507712.c4205547822@nixpkgs.nixlore.dev>
In-Reply-To: <507712@nixpkgs.nixlore.dev>
References: <507712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507712#issuecomment-4205547822
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on the results of the flutter precache run, the files in this directory are identical except for the ones that were deleted.
flutter precache: https://github.com/kyehn/flutter/tree/test1/bin/cache/artifacts/gradle_wrapper
nixpkgs: https://github.com/kyehn/flutter/tree/test2/bin/cache/artifacts/gradle_wrapper
