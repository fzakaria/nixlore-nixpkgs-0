From: "dwoffinden" <dwoffinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.iso4217parse: 0.6.2-unstable-2026-09-08 -> 0.6.2
Date: Sat, 07 Nov 2026 12:42:26 +0000
Message-ID: <584220.c6707083225@nixpkgs.nixlore.dev>
In-Reply-To: <584220@nixpkgs.nixlore.dev>
References: <584220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584220#issuecomment-6707083225
X-GitHub-Login: dwoffinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect that while this isn't following a tagged release, we need

```
passthru.updateScript = nix-update-script {
    extraArgs = [ "--version=branch" ];
  };
```

Also the changelog link is wrong, should be https://github.com/tammoippen/iso4217parse/releases/tag/v0.6.2

So I'm inclined not to bother merging this
