From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] free5gc: init; linuxKernel.packages.linux_6_6.gtp5g: init at 0.10.2
Date: Thu, 13 Aug 2026 06:05:07 +0000
Message-ID: <513782.c5276584395@nixpkgs.nixlore.dev>
In-Reply-To: <513782@nixpkgs.nixlore.dev>
References: <513782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513782#issuecomment-5276584395
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I finally had the time to fix the versionCheck. free5gc doesn't provide a --version option and the help page doesn't print the version. However running it without any parameters shows the version, right before the error message, that the configuration file cannot be found. I had trouble to implement simply no parameter in nix, because an empty string is being substituted with --version. However I noticed that I can add any argument without breaking the functionality.
