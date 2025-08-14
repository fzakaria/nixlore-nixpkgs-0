From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] junixsocket{,-native}-common: init at 2.10.1
Date: Thu, 14 Aug 2025 20:32:56 +0000
Message-ID: <427538.r3122045881@nixpkgs.nixlore.dev>
In-Reply-To: <427538@nixpkgs.nixlore.dev>
References: <427538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427538#pullrequestreview-3122045881
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good!

I ran `nixpkgs-review` on both `aarch64-darwin` and `aarch64-linux` and posted the results above. I also ran:

```
nix build .#junixsocket-common .#junixsocket-native-common
sha1sum result*/share/java/*
```

and verified the SHA-1 sums match Maven Central.

I did not build or run anything dependent on the JARs (but as they are new, we know nothing will be broken by them -- `nixpkgs-review` also verified this.)

Reviewed-by: msgilligan <msgilligan@users.noreply.github.com>
