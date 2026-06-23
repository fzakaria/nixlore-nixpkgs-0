From: "VitorCBSB" <VitorCBSB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-open: build failure - linux/of_gpio.h: no such file or directory (x86-linux)
Date: Tue, 23 Jun 2026 23:28:04 +0000
Message-ID: <532695.c4784400271@nixpkgs.nixlore.dev>
In-Reply-To: <532695@nixpkgs.nixlore.dev>
References: <532695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/532695#issuecomment-4784400271
X-GitHub-Login: VitorCBSB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DrTeagle All you need to do is change `config.boot.kernelPackages.nvidiaPackages.beta` (or whatever else you may have) to `config.boot.kernelPackages.nvidiaPackages.latest`. At least that worked for me.
