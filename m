From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: age
Date: Sat, 06 Sep 2025 10:04:27 +0000
Message-ID: <440519.c3261739328@nixpkgs.nixlore.dev>
In-Reply-To: <440519@nixpkgs.nixlore.dev>
References: <440519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440519#issuecomment-3261739328
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like a bit flip:
```
$ python3 -c 'print(bin(ord("\'") ^ ord("/")))'
0b1000
```
