From: "Nivalux" <Nivalux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.11] linuxPackages.nvidiaPackages.production: 580.119.02 -> 580.142
Date: Wed, 25 Mar 2026 15:07:17 +0000
Message-ID: <500757.c4127356556@nixpkgs.nixlore.dev>
In-Reply-To: <500757@nixpkgs.nixlore.dev>
References: <500757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500757#issuecomment-4127356556
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To my understanding the nvidia drivers are not backported to the current versions, if not needed. But I could be wrong about that.

I stopped at 580.126.18 because the goal was to unbreak the linux 6.19 build and that's the version where they did that. (https://www.nvidia.com/en-gb/drivers/details/264101/)
If I should update it to a later version, please let me know and I cherry-pick those as well.
