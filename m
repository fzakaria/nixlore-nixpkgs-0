From: "a-gavin" <a-gavin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hostapd: enable cli line editing and history
Date: Tue, 11 Nov 2025 07:00:22 +0000
Message-ID: <460584.c3515259263@nixpkgs.nixlore.dev>
In-Reply-To: <460584@nixpkgs.nixlore.dev>
References: <460584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460584#issuecomment-3515259263
X-GitHub-Login: a-gavin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First time PR here, so very open to feedback if I missed anything!

I ran the following `nixpkgs-review` command and have successfully used the resulting `hostapd` binary with a handful of basic open, WPA2, WPA3 configs.

```Bash
nix run nixpkgs#nixpkgs-review -- rev HEAD -p hostapd
```
