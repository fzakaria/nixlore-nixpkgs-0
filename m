From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotiflac: init at 7.1.6
Date: Wed, 04 Mar 2026 17:05:18 +0000
Message-ID: <486412.c3998891233@nixpkgs.nixlore.dev>
In-Reply-To: <486412@nixpkgs.nixlore.dev>
References: <486412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486412#issuecomment-3998891233
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I assumed that `buildGo126Module` was not necessary as i explicitly specified what compiler to use.

Look [here](https://github.com/NixOS/nixpkgs/blob/b37e9a20788a3b85ca8405294b794767ad85499e/pkgs/top-level/all-packages.nix#L7792), `buildGoModule` is just an alias for `buildGo125Module`.
