From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nomad: init at 2025.11.2
Date: Tue, 23 Jun 2026 21:28:14 +0000
Message-ID: <469029.c4783616616@nixpkgs.nixlore.dev>
In-Reply-To: <469029@nixpkgs.nixlore.dev>
References: <469029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469029#issuecomment-4783616616
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like nomad isn't very actively developed anymore.
The nvim-oxi dependency [is still pinned with the nvim-0.11 feature](https://github.com/nomad/nomad/blob/3c1cae0be14c970155ec51271a8e7a68d0fd2204/crates/neovim/Cargo.toml#L33).
So perhaps it's not worth packaging this...
