From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/run0: persistentAuth does not seem to work
Date: Fri, 27 Nov 2026 17:59:29 +0000
Message-ID: <594271.c7225001170@nixpkgs.nixlore.dev>
In-Reply-To: <594271@nixpkgs.nixlore.dev>
References: <594271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/594271#issuecomment-7225001170
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> yeah I am using dbus-broker
> 
> edit: well, the default is broker anyway https://search.nixos.org/options?channel=unstable&query=services.dbus.implementation , and I haven't touched this option
> 
> edit 2: i tried setting it to dbus instead which didn't help

yeah persistent auth can only work on `dbus-broker`
