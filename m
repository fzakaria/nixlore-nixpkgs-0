From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waydroid-helper: {0.2.7 -> 0.2.9, bump to fuse3}
Date: Fri, 05 Jun 2026 11:14:20 +0000
Message-ID: <528340.c4630963998@nixpkgs.nixlore.dev>
In-Reply-To: <528340@nixpkgs.nixlore.dev>
References: <528340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528340#issuecomment-4630963998
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (Im guessing they provide some kind of compatibility symlink?)

That's why i'm hesitant to replace here. If the binary is provided through `bindfs` we'll likely break stuff by trying to be smart... Let's wait and see what upstream says
