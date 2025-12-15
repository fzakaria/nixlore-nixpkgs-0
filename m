From: "nixith" <nixith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: systemd-vmspawn requires OVMF files to function
Date: Mon, 15 Dec 2025 23:16:29 +0000
Message-ID: <471178.c3657997085@nixpkgs.nixlore.dev>
In-Reply-To: <471178@nixpkgs.nixlore.dev>
References: <471178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471178#issuecomment-3657997085
X-GitHub-Login: nixith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's nominally some other issues regarding this (I.e. virtiofsd isn't available to the package, so `--bind` fails.). I don't know if it's better to file more issues now, or wait until this is considered
