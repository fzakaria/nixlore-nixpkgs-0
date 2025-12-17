From: "amz-x" <amz-x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon: missing cursor-shape-v1 support
Date: Wed, 17 Dec 2025 10:28:37 +0000
Message-ID: <470695.c3664696141@nixpkgs.nixlore.dev>
In-Reply-To: <470695@nixpkgs.nixlore.dev>
References: <470695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470695#issuecomment-3664696141
X-GitHub-Login: amz-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like they added support for Mutter 49 after the version release:
https://github.com/elementary/greeter/compare/8.1.1...main

Is it possible to apply the Mutter 49 patch and see if it still crashes?
https://github.com/elementary/greeter/commit/3b82e4000b5f28f3bb4079291f8d441f3991e11a

There is still the Mutter 49 issue that has not been updated yet for Gala:
https://github.com/elementary/gala/issues/2556

Some progress made on finishing support for Mutter 49 here:
https://github.com/elementary/gala/pull/2702
