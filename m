From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: age
Date: Fri, 05 Sep 2025 23:11:39 +0000
Message-ID: <440519.c3260006259@nixpkgs.nixlore.dev>
In-Reply-To: <440519@nixpkgs.nixlore.dev>
References: <440519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440519#issuecomment-3260006259
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't reproduce the issue even when using the same nixpkgs version.

Could you please run
```shell
nix-store --verify-path /nix/store/r6g8ksyz42q28va8qjd021fwlxs010xw-source
```
?
