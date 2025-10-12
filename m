From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/grub: add support for loading deviceTree
Date: Sun, 12 Oct 2025 19:58:13 +0000
Message-ID: <446563.c3395304315@nixpkgs.nixlore.dev>
In-Reply-To: <446563@nixpkgs.nixlore.dev>
References: <446563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446563#issuecomment-3395304315
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that adding a `boot.loader.loadDeviceTree` option would make the `extlinux` module inconsistent in the sense that it would not be respecting this option, since it doesn't even use it. Though given that the `extlinux` module is inconsistent in other ways (e.g. it doesn't install specialisations), I don't think there's much we should do about that here.
