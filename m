From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iio-sensor-proxy: Fix on cros-ec devices (e.g. Framework 12)
Date: Tue, 22 Jul 2025 15:31:51 +0000
Message-ID: <427476.c3103406228@nixpkgs.nixlore.dev>
In-Reply-To: <427476@nixpkgs.nixlore.dev>
References: <427476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427476#issuecomment-3103406228
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with

```
# In one terminal
sudo systemctl stop iio-sensor-proxy
sudo ./result/libexec/iio-sensor-proxy

# In the other
sudo ./result/bin/monitor-sensor
```

on NixOS. Kernel 6.12 on Framework 12.
