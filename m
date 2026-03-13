From: "fuzzblob" <fuzzblob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linux kernel 6.18.3: MT7925 WiFi driver missing (regression from 6.18.2)
Date: Fri, 13 Mar 2026 14:14:01 +0000
Message-ID: <477924.c4055416702@nixpkgs.nixlore.dev>
In-Reply-To: <477924@nixpkgs.nixlore.dev>
References: <477924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477924#issuecomment-4055416702
X-GitHub-Login: fuzzblob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to resolve this by adding 

```
enableAllFirmware = true;
firmware = with pkgs; [ linux-firmware ];
```

to my config
