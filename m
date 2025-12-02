From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.production: 580.95.05 -> 580.105.08 (x86_64 only)
Date: Tue, 02 Dec 2025 21:26:20 +0000
Message-ID: <458794.c3604038704@nixpkgs.nixlore.dev>
In-Reply-To: <458794@nixpkgs.nixlore.dev>
References: <458794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458794#issuecomment-3604038704
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Kiskae What do you think about rolling `production` back to 580.95.05 and moving 580.105.08 to `latest`? (seeing the bug in this update affects more people than anticipated)

That would be fine by me, but slightly annoying if we want to backport it.
There probably needs to be some discussion about better ways to support driver releases. (Both in stable and unstable)

> That is for the beta branch, so not relevant for what driver we default to (feel free to update the `beta` attribute to this driver in a PR though!)

https://github.com/NixOS/nixpkgs/pull/467274
