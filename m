From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glide-browser: init
Date: Mon, 25 May 2026 14:02:57 +0000
Message-ID: <447604.c4534854374@nixpkgs.nixlore.dev>
In-Reply-To: <447604@nixpkgs.nixlore.dev>
References: <447604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447604#issuecomment-4534854374
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried to build this again and got:
```
error: build of '/nix/store/g2m6m2pgh800ca6bc97abxsd7ajz5xmv-firefox-glide-browser-src-patched-pnpm-deps.drv' on 'ssh://nixBuild@builder' failed: hash mismatch in fixed-output derivation '/nix/store/g2m6m2pgh800ca6bc97abxsd7ajz5xmv-firefox-glide-browser-src-patched-pnpm-deps.drv':
         specified: sha256-hsHUpqvgiPare57csKurFdH6OUgty1Ntq9io2b7zyRw=
            got:    sha256-FJKvBhLcYUUnHIIARLbs2zNkGuxQVFhF8XIVjfhMQeg=
```
