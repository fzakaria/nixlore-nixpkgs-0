From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bind: fix check of config file
Date: Sun, 22 Mar 2026 16:19:07 +0000
Message-ID: <501959.c4106534679@nixpkgs.nixlore.dev>
In-Reply-To: <501959@nixpkgs.nixlore.dev>
References: <501959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501959#issuecomment-4106534679
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the one hand I'm a bit wary it may break people's more complicated configs, on the other hand it's really easy to disable if it does. I'm in favor of biting the bullet and at least preventing simple mistakes from bringing down DNS for people.
