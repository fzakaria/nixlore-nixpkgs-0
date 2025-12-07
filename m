From: "luqasn" <luqasn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.prowlarr doesn't use dataDir option
Date: Sun, 07 Dec 2025 21:14:43 +0000
Message-ID: <445983.c3623406475@nixpkgs.nixlore.dev>
In-Reply-To: <445983@nixpkgs.nixlore.dev>
References: <445983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445983#issuecomment-3623406475
X-GitHub-Login: luqasn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't the main problem that the data bind goes to `/var/lib/private/prowlarr` while the systemd unit will not create a symlink from `/var/lib/prowlarr` to `private/prowlarr` because the relevant systemd option is not set?
