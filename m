From: "Sposito" <Sposito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-container-toolkit: Boot deadlock with udev and wait-for-nvidia-devices in 1.18.0
Date: Fri, 21 Nov 2025 14:14:20 +0000
Message-ID: <463645.c3563196227@nixpkgs.nixlore.dev>
In-Reply-To: <463645@nixpkgs.nixlore.dev>
References: <463645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463645#issuecomment-3563196227
X-GitHub-Login: Sposito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lucky me a fix is already available, I was having this issue at boot here just this morning  [Ryzen 7 5700G + B450m + RTX 3090]
[Rebuilding now ](https://git.sr.ht/~sposito/nix-conf/commit/114cadcd647a8b99fb2409558949cfbe18269499) with c94dd0f69e216e2e71b7661119d96daec1bcc583   ,  I can report any logs if it would help at any capacity, cheers!
