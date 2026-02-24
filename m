From: "KristijanZic" <KristijanZic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pana: init at 0.23.10
Date: Tue, 24 Feb 2026 03:44:59 +0000
Message-ID: <491086.c3948750174@nixpkgs.nixlore.dev>
In-Reply-To: <491086@nixpkgs.nixlore.dev>
References: <491086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491086#issuecomment-3948750174
X-GitHub-Login: KristijanZic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> $ EDITOR=echo nix edit --file . dart
> /nix/store/gcf1p209bczcpvyd2mwa4prv8znxhx6g-source/pkgs/development/compilers/dart/default.nix

I don't want to get the store path but rather the repository path. Let's stay with the solution I've already implemented because it looks more explicit. Hijacking the EDITOR to store the path seems a bit hacky to me.
