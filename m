From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fw-fanctrl: Fails to start
Date: Sat, 19 Jul 2025 20:57:23 +0000
Message-ID: <426282.c3092567873@nixpkgs.nixlore.dev>
In-Reply-To: <426282@nixpkgs.nixlore.dev>
References: <426282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426282#issuecomment-3092567873
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can also provide an empty strategy (!=null), which is the minimal config, to get it to work:
```nix
  hardware.fw-fanctrl = {
    enable = true;
    config.strategies = { };
  };
```
