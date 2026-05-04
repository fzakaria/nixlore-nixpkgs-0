From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.11] wireshark: 4.6.4 -> 4.6.5
Date: Mon, 04 May 2026 14:38:00 +0000
Message-ID: <515403.c4371934451@nixpkgs.nixlore.dev>
In-Reply-To: <515403@nixpkgs.nixlore.dev>
References: <515403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515403#issuecomment-4371934451
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somehow that committed updated FOD hash does not match the one I get locally:

```
error: hash mismatch in fixed-output derivation '/nix/store/gcd7khqhw1kq2r3h7axircyig3xgjr16-source.drv':
         specified: sha256-U30OJ8m+L/EVLN7NrqWNl77IMaO2cnw2N5uWzLVJE30=
            got:    sha256-Zvrwxjp4LK2J3QnxmPxKKrU01YHQvPyp54UWzeGNCjA=
```
