From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.production: 570.181 -> 580.76.05
Date: Sun, 17 Aug 2025 09:00:55 +0000
Message-ID: <433366.c3194242550@nixpkgs.nixlore.dev>
In-Reply-To: <433366@nixpkgs.nixlore.dev>
References: <433366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433366#issuecomment-3194242550
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For future reference: this driver update introduces a regression for many Vulkan Wayland applications, making them completely unresponsive in certain scenarios (affecting Zed, several Gnome apps).
Of course it's on Nvidia for making the wrong call of making this the new production driver (as these issues were already reported while 580 was in beta).

More information here: https://forums.developer.nvidia.com/t/580-release-feedback-discussion/341205/13

Notably, "Added support for the fifo-v1 Wayland protocol on Vulkan." seems to be the source of the trouble.
