From: "Nivalux" <Nivalux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noctalia-shell: 4.4.3 -> 4.5.0
Date: Wed, 18 Feb 2026 15:00:13 +0000
Message-ID: <491723.c3921318417@nixpkgs.nixlore.dev>
In-Reply-To: <491723@nixpkgs.nixlore.dev>
References: <491723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491723#issuecomment-3921318417
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I realized we are not supporting bluetooth.
> 
> I don't use bluetooth myself and so I haven't tested, but adding `bluez` to the `runtimeDeps` should be enough for users with a properly configured `hardware.bluetooth.*`.
> 
> LGTM otherwise.

LGTM.
Have been using 4.5.0 today as well with no issues.
On my machine Bluetooth does work as is, but adding it as a `runtimeDeps` is probably the safe choice.
