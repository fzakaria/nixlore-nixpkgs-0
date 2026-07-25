From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/roundcube: cannot upload attachment smaller than maxAttachmentSize
Date: Sat, 25 Jul 2026 11:01:02 +0000
Message-ID: <506235.c5078241445@nixpkgs.nixlore.dev>
In-Reply-To: <506235@nixpkgs.nixlore.dev>
References: <506235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/506235#issuecomment-5078241445
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing this fail again:

```
[error] 99786#99786: *74172 client intended to send too large body: 12971703 bytes, client: XXX, server: webmail.XXX, request: "POST /?_task=mail&_from=compose&_id=XXX&_uploadid=uploadXXX&_action=upload HTTP/2.0", host: "webmail.XXX", referrer: "https://webmail.XXX/?_task=mail&_action=compose&_id=XXX"
```

very confused whether I mis-tested this before or something else failed
