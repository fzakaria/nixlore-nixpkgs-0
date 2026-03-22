From: "PRESFIL" <PRESFIL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] throne: 1.0.13 -> 1.1.2
Date: Sun, 22 Mar 2026 08:10:08 +0000
Message-ID: <489883.c4105770637@nixpkgs.nixlore.dev>
In-Reply-To: <489883@nixpkgs.nixlore.dev>
References: <489883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489883#issuecomment-4105770637
X-GitHub-Login: PRESFIL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I switched to yours `nixpkgs` fork. I can't fully test TUN-mode because can't enable DNS-hijack:

- https://github.com/throneproj/Throne/issues/1295

Without DNS-hijack I getting following error:

```
ERROR[0000] dns/underlying[dns-direct]: No default interface
```

We might even have to wait until 1.1.2 because it's a cross-platform bug,
hopefully there will be a minor release in Throne to fix it.
