From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nixos-rebuild-ng (darwin, sandbox issue)
Date: Tue, 21 Apr 2026 18:25:47 +0000
Message-ID: <511860.c4290869170@nixpkgs.nixlore.dev>
In-Reply-To: <511860@nixpkgs.nixlore.dev>
References: <511860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511860#issuecomment-4290869170
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems weird to have nobody else reporting this, and I don't see any obvious culprit changes / commits to have caused this to suddenly pop up.

I don't *think* it's the nix version because this also fails:

```
$ nix run github:nixos/nixpkgs/release-25.11#nix -- build .#nixos-rebuild-ng
```

Yes, my build succeeds with https://github.com/NixOS/nixpkgs/pull/512154 -- thank you. Though I'm still super curious about what caused this issue to suddenly popup.
