From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libkrun-efi: 1.15.1 -> 1.16.0
Date: Wed, 17 Dec 2025 10:57:53 +0000
Message-ID: <470866.c3664815944@nixpkgs.nixlore.dev>
In-Reply-To: <470866@nixpkgs.nixlore.dev>
References: <470866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470866#issuecomment-3664815944
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not have a fix. Frankly, I would expect you to figure it out since you posted this PR. :)

By the look of it, it's a bug in their build system: `init` is not being built but expected. There was a macos related fix upstream since the tag but it's not included here: https://github.com/containers/libkrun/commit/56ff76bfb53debf3c782cd6c1617a4e53fa9158b

Regardless, it didn't fix the issue in my testing. And it also hardcodes clang path which is not acceptable for Nixpkgs. So there's some work to do.
