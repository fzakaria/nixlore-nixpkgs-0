From: "husjon" <husjon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pureref: 2.0.3 -> 2.1.1
Date: Wed, 25 Mar 2026 12:12:43 +0000
Message-ID: <485934.c4126097037@nixpkgs.nixlore.dev>
In-Reply-To: <485934@nixpkgs.nixlore.dev>
References: <485934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485934#issuecomment-4126097037
X-GitHub-Login: husjon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No worries at all.

It seem like version 2.1.1 is now out and has replaced 2.1.0.
I tried downloading 2.1.0 but it ended up with a binary match with 2.1.1, while 2.0.3 on the other hand is still available (this is reflected in on their Download page).

I guess this is what you've seen in the past when the hash suddenly changes.

```
/tmp 
❯  sha256sum PureRef-2.*                      
5335746d6e9d4d9ff41e27bf43786d5a7c16ff3255e19ed674050e95abfc68f1  PureRef-2.0.3_x64.deb
2a4f52986ba826deed1fb8fc01d4287e94a0a14b11185af9f65cc1973ef7ba65  PureRef-2.1.0_x64.deb
2a4f52986ba826deed1fb8fc01d4287e94a0a14b11185af9f65cc1973ef7ba65  PureRef-2.1.1_x64.deb
```

I guess I could update the version and hash to the one for 2.1.1 for now?
