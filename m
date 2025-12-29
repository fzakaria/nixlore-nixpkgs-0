From: "sinelaw" <sinelaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fresh-editor: init at 0.1.67
Date: Mon, 29 Dec 2025 20:09:02 +0000
Message-ID: <475139.c3697397937@nixpkgs.nixlore.dev>
In-Reply-To: <475139@nixpkgs.nixlore.dev>
References: <475139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475139#issuecomment-3697397937
X-GitHub-Login: sinelaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not familiar with nix packaging. Will it include plugins/ in the same directory where the binary will reside?
For other distributions we've followed this pattern: binary 'fresh' resides next to plugins/ and /usr/bin/fresh is just a symlink
