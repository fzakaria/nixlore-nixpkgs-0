From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-boot: add options for entry naming and date format
Date: Sun, 31 May 2026 07:35:14 +0000
Message-ID: <516959.c4586070646@nixpkgs.nixlore.dev>
In-Reply-To: <516959@nixpkgs.nixlore.dev>
References: <516959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516959#issuecomment-4586070646
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did this. 

```
  boot.loader.systemd-boot.includeDistroName = false;
  boot.loader.systemd-boot.entryNamePrefix = "#";
```

I noticed that there is a space between # and number
