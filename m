From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sebaubuntu-libs: init at 1.5.0-unstable-2025-07-25
Date: Mon, 29 Sep 2025 06:21:17 +0000
Message-ID: <433029.c3345195586@nixpkgs.nixlore.dev>
In-Reply-To: <433029@nixpkgs.nixlore.dev>
References: <433029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433029#issuecomment-3345195586
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would want to package AIK in nixpkgs as unfree software and then patch seubuntu_libs.libaik so that it uses AIK from nixpkgs. Otherwise, any package and development environment that depends on `seubuntu_libs.libaik` will need an FHS env to work. (Also downloading unfree executable binaries at run time to implement a core functionality seems fishy?)
