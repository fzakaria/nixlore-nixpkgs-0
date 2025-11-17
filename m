From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/envfs: enabling envfs causes systemd boot failure if impermanence is also enabled
Date: Mon, 17 Nov 2025 13:49:21 +0000
Message-ID: <462556.c3541925333@nixpkgs.nixlore.dev>
In-Reply-To: <462556@nixpkgs.nixlore.dev>
References: <462556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462556#issuecomment-3541925333
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't tried, but I think this is still the case. The role of impermanence here is that it causes `/usr` to not be present on boot. The only thing that creates `/usr` is the activation script which is disabled by envfs.
