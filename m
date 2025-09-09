From: "nipsy" <nipsy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox-GuestAdditions: VMSVGA broken again in unstable
Date: Tue, 09 Sep 2025 02:48:21 +0000
Message-ID: <432883.c3268663730@nixpkgs.nixlore.dev>
In-Reply-To: <432883@nixpkgs.nixlore.dev>
References: <432883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432883#issuecomment-3268663730
X-GitHub-Login: nipsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@codethief Based on https://search.nixos.org/options?channel=unstable&show=services.xserver.videoDrivers&query=services.xserver.videoDrivers showing the default as including the modesetting driver, I imagine that's what you had before when you originally reported the other issue before temporarily fixing it with the vmware driver.

Since the vmware driver looks to be somewhat defunct now due to the underlying Mesa changes, I'm guessing your bug report still stands as you originally filed it.  But you can certainly double check that by looking at /var/log/X.0.log to see which driver is getting selected when you don't specify it.

@K900 feel free to close this.  I was leaving it open in case something more needed to be done to clean up this broken vmware driver.
