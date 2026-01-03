From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: easytag
Date: Sat, 03 Jan 2026 14:49:09 +0000
Message-ID: <476039.c3707102262@nixpkgs.nixlore.dev>
In-Reply-To: <476039@nixpkgs.nixlore.dev>
References: <476039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476039#issuecomment-3707102262
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Definitely a compiler upgrade (C23 and more Werror flags)., I've hacked around with https://github.com/KoviRobi/nixos-config/commit/baec946c429706e3e9fe6836b3535adb7e62efcf (I also had to fix pasystray for same compiler upgrade reasons https://github.com/KoviRobi/nixos-config/commit/661e0ed506a4216caf59abf8b7609e62964e2a83 but that's also fixed upstream in https://github.com/NixOS/nixpkgs/pull/476003/files)

Edit: I've put my easy changes as https://gitlab.gnome.org/GNOME/easytag/-/merge_requests/24 and also left a comment about the compile flags at https://gitlab.gnome.org/GNOME/easytag/-/issues/109
Edit: The `Werror=pointer-compare` is fixed upstream: https://github.com/KoviRobi/nixos-config/commit/4fd52faaaa3dbf875864f512c224d03b4b4848d6
