From: "js6pak" <js6pak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpu-screen-recorder-gtk: cannot record, `kms server died or never started`
Date: Wed, 18 Mar 2026 19:25:39 +0000
Message-ID: <500936.c4085063564@nixpkgs.nixlore.dev>
In-Reply-To: <500936@nixpkgs.nixlore.dev>
References: <500936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500936#issuecomment-4085063564
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if I should expect the home-manager option to [...]

By design home-manager will only touch your home directory, so it won't modify system files. And it can be used without nixos, so it can't change nixos options either.
You would want #193880 instead.
