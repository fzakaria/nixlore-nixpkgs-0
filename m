From: "nstgc" <nstgc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: extest: Is built as a 32b binary, but Steam is now 64b
Date: Sun, 15 Nov 2026 00:18:44 +0000
Message-ID: <587088.c6886479379@nixpkgs.nixlore.dev>
In-Reply-To: <587088@nixpkgs.nixlore.dev>
References: <587088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/587088#issuecomment-6886479379
X-GitHub-Login: nstgc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, hopefully it makes it into NixOS 26.11.

In the meantime, I'm not sure how to `LD_PRELOAD`. Version 1.0.3 of extest is 64b on my system, but when I try
```
$ LD_PRELOAD=/nix/store/fzblv8b2ad4hrc5c93kazvhqlc0arf7l-extest-1.0.3/lib/libextest.so steam
```
Steam still tries loading version 1.0.2.
