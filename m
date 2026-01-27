From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ladybugdb, python3Packages.real-ladybug: init at 0.14.1
Date: Tue, 27 Jan 2026 18:39:53 +0000
Message-ID: <484447.c3806856625@nixpkgs.nixlore.dev>
In-Reply-To: <484447@nixpkgs.nixlore.dev>
References: <484447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484447#issuecomment-3806856625
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should also use the `finalAttrs` pattern in `buildPythonPackage` like you did for `stdenv.mkDerivation`.
See: [finalAttrs vs rec](https://github.com/NixOS/nixpkgs/issues/315337#issuecomment-2138814370)
