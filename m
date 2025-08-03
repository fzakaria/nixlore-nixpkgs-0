From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] privatebin: 1.7.8 -> 2.0.0
Date: Sun, 03 Aug 2025 03:38:16 +0000
Message-ID: <429227.c3146951126@nixpkgs.nixlore.dev>
In-Reply-To: <429227@nixpkgs.nixlore.dev>
References: <429227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429227#issuecomment-3146951126
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Should we bump https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/privatebin.nix#L155 to 8.4?
> 
> Why not simply use the default `php` version? Currently this is the same as `php84`

I seem to remember a discussion where 8.4 had some bug which was mentioned to me so I had decided to restrict it to 8.3. I don't think that exists anymore, so we can do that in a separate PR.
