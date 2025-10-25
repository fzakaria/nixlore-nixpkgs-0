From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.phpstan: 2.1.29 -> 2.1.31
Date: Sat, 25 Oct 2025 18:08:08 +0000
Message-ID: <449898.c3446990007@nixpkgs.nixlore.dev>
In-Reply-To: <449898@nixpkgs.nixlore.dev>
References: <449898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449898#issuecomment-3446990007
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I discussed about this with PHPStan's author, I also proposed a PR to fix the issue at https://github.com/ondrejmirtes/composer-attribute-collector/pull/3 but since Nix is using PHPStan built from source, it is **not supported**. The only supported way is via the PHAR distribution. IMO, I don't share this PoV but it's not a big deal for me now as I don't plan to use PHP in the future.
