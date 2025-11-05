From: "Letgamer" <Letgamer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerdp: add configurability, fix missing pulseaudio
Date: Wed, 05 Nov 2025 13:15:03 +0000
Message-ID: <456781.c3491151624@nixpkgs.nixlore.dev>
In-Reply-To: <456781@nixpkgs.nixlore.dev>
References: <456781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456781#issuecomment-3491151624
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please also add configuration for RDP2TCP Flags:
```
-DCHANNEL_RDP2TCP=ON \
-DCHANNEL_RDP2TCP_CLIENT=ON \
```
as seen in:
https://github.com/FreeRDP/FreeRDP/blob/master/packaging/deb/freerdp-nightly/rules

Also we should probably enable the same default featureset as Debian has I guess
