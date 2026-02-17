From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/websurfx: init module
Date: Tue, 17 Feb 2026 22:46:41 +0000
Message-ID: <471684.c3917469471@nixpkgs.nixlore.dev>
In-Reply-To: <471684@nixpkgs.nixlore.dev>
References: <471684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471684#issuecomment-3917469471
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello everybody. Thanks to NickCao, the module looks a lot cleaner now.
I've removed the redis option because of https://github.com/NixOS/nixpkgs/pull/471684#issuecomment-3911492731.
The service is using a dynamic user now and the directory /var/lib/websurfx doesn't exist anymore.

I've confirmed that this module works on aarch64-linux with v1.24.47.
Changing the settings like port or search engines is still working.

It would be awesome if you could review the new changes that we can get this merged (hopefully).

Have a great day!
