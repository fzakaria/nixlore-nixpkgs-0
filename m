From: "dubyatp" <dubyatp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager: 10-second delay for wifi after wake
Date: Thu, 08 Jan 2026 14:54:39 +0000
Message-ID: <476906.c3724239005@nixpkgs.nixlore.dev>
In-Reply-To: <476906@nixpkgs.nixlore.dev>
References: <476906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476906#issuecomment-3724239005
X-GitHub-Login: dubyatp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I did some more digging on this issue, starting to wonder if it's related to the hardening done to `wpa_supplicant` via https://github.com/NixOS/nixpkgs/pull/427528 by @rnhmjoj 

FWIW my NM configuration is pretty minimal:

```
  networking = {
    hostName = config.my.hostname;
    networkmanager = {
      enable = true;
    };
  };
```
