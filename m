From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ostui: init at 1.0.4
Date: Sat, 06 Sep 2025 19:12:42 +0000
Message-ID: <440684.c3263066622@nixpkgs.nixlore.dev>
In-Reply-To: <440684@nixpkgs.nixlore.dev>
References: <440684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440684#issuecomment-3263066622
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin build fails with

```
┃        > Running phase: buildPhase
┃        > Building subPackage .
┃        > # ser1.net/ostui/remote
┃        > remote/mpmedia_mac.go:198:35: cannot use positionSeconds (variable of type float64) as int value in argument to mp.player.SeekAbsolute
```

This looks like a legit type error to me: https://git.sr.ht/~ser/ostui/tree/main/item/remote/mpmedia_mac.go
