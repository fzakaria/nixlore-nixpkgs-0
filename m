From: "1sixth" <1sixth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jetbrains.pycharm: Frozen after Startup
Date: Wed, 12 Aug 2026 14:30:42 +0000
Message-ID: <551890.c5268201736@nixpkgs.nixlore.dev>
In-Reply-To: <551890@nixpkgs.nixlore.dev>
References: <551890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/551890#issuecomment-5268201736
X-GitHub-Login: 1sixth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can reproduce on commit 2fcb964de67fcf60b43471c55d5d99e61a9ccb5a using Plasma 6 on Wayland. `jetbrains.datagrip` also freezes and throws the same exception, while `jetbrains.idea` works fine.
