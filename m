From: "wyndon" <wyndon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faugus-launcher: 1.22.8 -> 2.0.6
Date: Mon, 20 Jul 2026 22:03:29 +0000
Message-ID: <543611.c5027719992@nixpkgs.nixlore.dev>
In-Reply-To: <543611@nixpkgs.nixlore.dev>
References: <543611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543611#issuecomment-5027719992
X-GitHub-Login: wyndon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't provide lsfg-vk. We just fix the path in the software itself, so that lsfg-vk works if the user decides to install it and use it. That's different and completely fine. It doesn't work by default if you don't install it.

Aside from lsfg-vk, I don't see anything else that was already there that was optional. umu-launcher is mandatory for Faugus to work.

It's unnecessary to provide an override, if the user wants to use gamemode and mangohud, they just add them to their config and it works.
