From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microcode-intel: 20260812 -> 20260925
Date: Sat, 26 Sep 2026 08:13:31 +0000
Message-ID: <567002.r5325152789@nixpkgs.nixlore.dev>
In-Reply-To: <567002@nixpkgs.nixlore.dev>
References: <567002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567002#pullrequestreview-5325152789
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Still boots:

```
> lscpu | grep 'Model name'
Model name:                              Intel(R) Core(TM) Ultra 7 155H
> lscpu | grep Stepping
Stepping:                                4
> journalctl -k --grep microcode
 9月 26 16:10:59 nixos kernel: microcode: Current revision: 0x0000002b
 9月 26 16:10:59 nixos kernel: microcode: Updated early from: 0x00000028
```

but I only have an early stepping available to me at this moment.

Reviewed-by: JohnAZoidberg <JohnAZoidberg@users.noreply.github.com>
