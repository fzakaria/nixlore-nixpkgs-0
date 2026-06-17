From: "Ambrosia" <Ambrosia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-open: build failure - linux/of_gpio.h: no such file or directory (x86-linux)
Date: Wed, 17 Jun 2026 15:43:20 +0000
Message-ID: <532695.c4732406772@nixpkgs.nixlore.dev>
In-Reply-To: <532695@nixpkgs.nixlore.dev>
References: <532695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/532695#issuecomment-4732406772
X-GitHub-Login: Ambrosia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same issue, turns out the current the beta package (595.45) isn't compatible with Linux 7.1. Switching to the latest package solved the issue! (610.43)
