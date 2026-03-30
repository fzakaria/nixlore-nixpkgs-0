From: "auscyber" <auscyber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] helium: init at 0.20.3
Date: Mon, 30 Mar 2026 04:02:02 +0000
Message-ID: <498572.c4152001474@nixpkgs.nixlore.dev>
In-Reply-To: <498572@nixpkgs.nixlore.dev>
References: <498572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498572#issuecomment-4152001474
X-GitHub-Login: auscyber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i have this for the binary release https://github.com/auscyber/dotfiles/blob/master/packages/helium/default.nix

as there is high risk to a source package of helium in this as it puts a lot of load on hydra, this current derivation doesn't include darwin but can be merged with the darwin config
this binary package importantly is not using the AppImage and is based on the aur package.

the appimage has a variety of problems including struggling to work with 1password and other programs that require application paths for nativemessaginghosts
