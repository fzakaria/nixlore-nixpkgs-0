From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xpadneo: enable bluetooth
Date: Tue, 03 Feb 2026 05:42:49 +0000
Message-ID: <483838.c3839179904@nixpkgs.nixlore.dev>
In-Reply-To: <483838@nixpkgs.nixlore.dev>
References: <483838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483838#issuecomment-3839179904
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

caused infinite recursion in one of my configurations

```
hardware.xpadneo.enable = lib.mkIf (novirt && config.hardware.bluetooth.enable) true;
```

where novirt is true
