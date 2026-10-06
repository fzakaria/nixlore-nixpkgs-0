From: "kacper-uminski" <kacper-uminski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uu-shadow: init at 0.6.0
Date: Tue, 06 Oct 2026 12:23:06 +0000
Message-ID: <546635.c6016140009@nixpkgs.nixlore.dev>
In-Reply-To: <546635@nixpkgs.nixlore.dev>
References: <546635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546635#issuecomment-6016140009
X-GitHub-Login: kacper-uminski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The crate name in Cargo.toml is to have a different name to the shadow crate on crates.io. Most other uutils projects just use the regular name, without uu.

I still think `uutils-shadow` would be more coherent in the context of nixpkgs. It's called that in other repos, such as the [AUR](https://aur.archlinux.org/packages/uutils-shadow).
