From: "rprije" <rprije@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium,google-chrome,electron: Gets stuck on `Etc/Unknown` (UTC) if `systemd-timedated` sets `/etc/localtime`
Date: Mon, 16 Mar 2026 01:09:05 +0000
Message-ID: <499098.c4064435003@nixpkgs.nixlore.dev>
In-Reply-To: <499098@nixpkgs.nixlore.dev>
References: <499098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499098#issuecomment-4064435003
X-GitHub-Login: rprije
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```$ echo $TZ
$ echo ${TZ:-not set}
not set
$```

```$ file -L /etc/localtime 
/etc/localtime: timezone data (fat), version 2, no gmt time flags, 4 std time flags, no leap seconds, 154 transition times, 4 local time types, 14 abbreviation chars
```
