From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system76-keyboard-configurator: build on darwin
Date: Mon, 08 Dec 2025 02:10:30 +0000
Message-ID: <468313.c3624187362@nixpkgs.nixlore.dev>
In-Reply-To: <468313@nixpkgs.nixlore.dev>
References: <468313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468313#issuecomment-3624187362
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess you can replace that command with icnsutil:

```
=> icnsutil --help
Usage: icnsutil -c {icns | iconset} [-o file] file
```
