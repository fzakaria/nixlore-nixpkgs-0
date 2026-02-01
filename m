From: "bakaq" <bakaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Booting stuck at "Reached target graphical interface" after installing nvidia proprietary drivers (FIXED)
Date: Sun, 01 Feb 2026 19:51:35 +0000
Message-ID: <479245.c3831862116@nixpkgs.nixlore.dev>
In-Reply-To: <479245@nixpkgs.nixlore.dev>
References: <479245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479245#issuecomment-3831862116
X-GitHub-Login: bakaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same is happening to me. What fixed it was turning off PRIME offload. I have a Maxwell NVidia GPU, and it says on the wiki that this feature only works on Turing and newer, but it did work fine in my computer, even in a separate tty when this problem here is happening. I think the power management side of PRIME offload is Turing+ only, but the general functionality seems to work on Maxwell.

Maybe something changed recently that made the PRIME offload configurarion more Turing+ specific?
