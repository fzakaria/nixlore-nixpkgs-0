From: "chermnyx" <chermnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] kdePackages: Plasma 6.5.5 -> 6.6
Date: Wed, 14 Jan 2026 13:21:37 +0000
Message-ID: <479797.c3749544194@nixpkgs.nixlore.dev>
In-Reply-To: <479797@nixpkgs.nixlore.dev>
References: <479797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479797#issuecomment-3749544194
X-GitHub-Login: chermnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have a core dump for `plasmalogin-helper`?

It doesn't show up in coredumpctl so I don't know how to get it 

The activation script shows the following:
```
activating the configuration...
reloading user units for chermnyx...
restarting sysinit-reactivation.target
the following new units were started: drkonqi-coredump-processor@2-24769-42850_42851-0.service, getty@tty1.service, NetworkManager-dispatcher.service, systemd-coredump@2-24769-42850_42851-0.service
```
