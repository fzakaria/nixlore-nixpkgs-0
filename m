From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yardstick: init at 0.17.0
Date: Mon, 16 Nov 2026 23:02:29 +0000
Message-ID: <588454.c6932000879@nixpkgs.nixlore.dev>
In-Reply-To: <588454@nixpkgs.nixlore.dev>
References: <588454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588454#issuecomment-6932000879
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If not set then `BuildDate` is empty.

```bash
$ ./result/bin/yardstick version
Application: yardstick
Version:    0.17.0
BuildDate:  [not provided]
[...]
```

I guess that we could ignore it as there will probably be no side-effect. At the other hand it doesn't harm to set and follow upstream's build process.
