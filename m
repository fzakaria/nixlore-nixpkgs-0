From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nmstate: clean up vendor tarball usage, add updateScript
Date: Mon, 06 Jul 2026 19:32:37 +0000
Message-ID: <532152.c4896853084@nixpkgs.nixlore.dev>
In-Reply-To: <532152@nixpkgs.nixlore.dev>
References: <532152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532152#issuecomment-4896853084
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just pushed a commit that makes the update script also update the `vendorTarball` FOD.
It uses a feature of nix-update that's only used in 1 other package, but I might start using it more now that I figured out what exactly it does.

I think this solution is much more maintainable.
