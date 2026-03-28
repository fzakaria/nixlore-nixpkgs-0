From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mousam: 1.4.2 -> 2.0.2
Date: Sat, 28 Mar 2026 04:49:53 +0000
Message-ID: <503861.c4147016089@nixpkgs.nixlore.dev>
In-Reply-To: <503861@nixpkgs.nixlore.dev>
References: <503861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503861#issuecomment-4147016089
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds on aarch64-darwin, but at startup:
```
Traceback (most recent call last):
  File "/nix/store/9yggmip4x177ldh1kbhvsqcgg1a1w36j-mousam-1.5.0/bin/.mousam-wrapped", line 35, in <module>
    locale.bindtextdomain('mousam', localedir)
    ^^^^^^^^^^^^^^^^^^^^^
AttributeError: module 'locale' has no attribute 'bindtextdomain'
```
Reported upstream https://github.com/amit9838/mousam/issues/262
