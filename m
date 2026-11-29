From: "hackeryarn" <hackeryarn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mudita-center: init at 3.2.0
Date: Sun, 29 Nov 2026 14:58:58 +0000
Message-ID: <446727.c7257726520@nixpkgs.nixlore.dev>
In-Reply-To: <446727@nixpkgs.nixlore.dev>
References: <446727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446727#issuecomment-7257726520
X-GitHub-Login: hackeryarn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@WolfangAukang This package does work with some tweaks. These is a linked issue on the actual package to get it full working with nix. That being said, it doesn't look like there has been much movement.

Since the package is just a wrapper around appimage, and it's easy enough to just install the app image, I am going to close this MR. That way we aren't merging a package that requires work arounds.
