From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Slint viewer: Fix macos build, compile with gettext feature
Date: Wed, 15 Jul 2026 09:53:20 +0000
Message-ID: <541996.r4702953381@nixpkgs.nixlore.dev>
In-Reply-To: <541996@nixpkgs.nixlore.dev>
References: <541996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541996#pullrequestreview-4702953381
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ack the `autoPatchelfHook` conditional, but I'm not sure if just enabling `gettext` will work, since that uses https://docs.rs/gettext-sys, which gets overridden [^1] [^2] here and there in nixpkgs. I can't test any of it though since I don't own a mac...

[^1]: https://github.com/NixOS/nixpkgs/blob/f11dc4aa75cbf03f20a9220b695e694bf9c773cb/pkgs/by-name/di/diebahn/package.nix#L63-L69
[^2]: https://github.com/NixOS/nixpkgs/pull/98471#issuecomment-703100014
