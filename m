From: "oati" <oati@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nibbler: init at 2.5.8
Date: Sun, 18 Oct 2026 00:13:42 +0000
Message-ID: <512882.c6243598885@nixpkgs.nixlore.dev>
In-Reply-To: <512882@nixpkgs.nixlore.dev>
References: <512882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512882#issuecomment-6243598885
X-GitHub-Login: oati
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Consider adding `nix-update-script` for automatic updates by @r-ryantm

I don't think this is necessary, since I believe this package is simple enough for `nixpkgs-update` to handle fine.
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#automatic-package-updates
