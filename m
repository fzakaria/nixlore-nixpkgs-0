From: "chrisheib" <chrisheib@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nvidia: `nova_core` can cause boot loop
Date: Tue, 23 Dec 2025 15:35:50 +0000
Message-ID: <473350.c3687064298@nixpkgs.nixlore.dev>
In-Reply-To: <473350@nixpkgs.nixlore.dev>
References: <473350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473350#issuecomment-3687064298
X-GitHub-Login: chrisheib
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me (xanmod, kde 6 wayland) it manifests as the driver not loading, display falling back to generic driver with 800x600 max and only one screen being enabled. ` boot.blacklistedKernelModules = ["nouveau" "nova_core"];` works fine, can probably omit nouveau.
