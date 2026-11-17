From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waydroid, nixos/waydroid: install the systemd unit and use it
Date: Tue, 17 Nov 2026 13:21:03 +0000
Message-ID: <589436.c6949247200@nixpkgs.nixlore.dev>
In-Reply-To: <589436@nixpkgs.nixlore.dev>
References: <589436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589436#issuecomment-6949247200
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> NixOS is unaffected: `virtualisation.waydroid` defines `systemd.services.waydroid-container` itself and doesn't add the package to `systemd.packages`, so the shipped unit isn't used there.

Should we use it there though? Maybe it avoids extra work?
