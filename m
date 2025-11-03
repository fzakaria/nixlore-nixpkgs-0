From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headson: init at 0.17.1
Date: Mon, 03 Nov 2025 02:28:26 +0000
Message-ID: <457950.c3478708462@nixpkgs.nixlore.dev>
In-Reply-To: <457950@nixpkgs.nixlore.dev>
References: <457950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457950#issuecomment-3478708462
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no idea why the darwin builds get different hash:

```
error: hash mismatch in fixed-output derivation '/nix/store/q74kaz0krd72x2vfw3hd1a4m2vq76n2b-source.drv':
         specified: sha256-m7GcCjxFjSEF/Y8o/789E4s+4QZhWUWI/lUvFz4xKQo=
            got:    sha256-PUCm+K4mQ7F/hkaSWbd/IYx9NG0it/VwIj4EVXeIVGU=
```
