From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nghttp3: 1.11.0 -> 1.12.0
Date: Wed, 24 Sep 2025 15:20:59 +0000
Message-ID: <445815.c3329331798@nixpkgs.nixlore.dev>
In-Reply-To: <445815@nixpkgs.nixlore.dev>
References: <445815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445815#issuecomment-3329331798
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```shell
$ curl --http3-only -v https://cloudflare-quic.com/
* Host cloudflare-quic.com:443 was resolved.
…
* using HTTP/3
* [HTTP/3] [0] OPENED stream for https://cloudflare-quic.com/
* [HTTP/3] [0] [:method: GET]
* [HTTP/3] [0] [:scheme: https]
* [HTTP/3] [0] [:authority: cloudflare-quic.com]
* [HTTP/3] [0] [:path: /]
* [HTTP/3] [0] [user-agent: curl/8.16.0]
* [HTTP/3] [0] [accept: */*]
> GET / HTTP/3
> Host: cloudflare-quic.com
> User-Agent: curl/8.16.0
> Accept: */*
…
<!DOCTYPE html>…</html>
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 445815 --package curl`
Commit: `201086487dc236e20a6164c3971e888b34bde684`

---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- curl
- curl.bin (curl.bin.bin, curl.bin.debug, curl.bin.dev, curl.bin.devdoc, curl.bin.man)
- curl.debug (curl.debug.bin, curl.debug.debug, curl.debug.dev, curl.debug.devdoc, curl.debug.man)
- curl.dev (curl.dev.bin, curl.dev.debug, curl.dev.dev, curl.dev.devdoc, curl.dev.man)
- curl.devdoc (curl.devdoc.bin, curl.devdoc.debug, curl.devdoc.dev, curl.devdoc.devdoc, curl.devdoc.man)
- curl.man (curl.man.bin, curl.man.debug, curl.man.dev, curl.man.devdoc, curl.man.man)
