From: "Lcchy" <Lcchy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] megacmd-bin: init at 2.4.0
Date: Sun, 14 Dec 2025 22:45:28 +0000
Message-ID: <463022.c3652333281@nixpkgs.nixlore.dev>
In-Reply-To: <463022@nixpkgs.nixlore.dev>
References: <463022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463022#issuecomment-3652333281
X-GitHub-Login: Lcchy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't looked into any details but this seems to work for me.

FYI megacmd seems to still think its 1.7.0 internally? Probably on Mega's side.

```
$ nix build github:lunik1/nixpkgs/megacmd-bin#megacmd-bin && ./result/bin/mega-version

MEGAcmd version: 1.7.0.0: code 1070000
```
