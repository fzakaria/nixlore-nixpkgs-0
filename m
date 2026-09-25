From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sysusers: fix group membership for non-static UIDs
Date: Fri, 25 Sep 2026 16:01:09 +0000
Message-ID: <566883.c5835437192@nixpkgs.nixlore.dev>
In-Reply-To: <566883@nixpkgs.nixlore.dev>
References: <566883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566883#issuecomment-5835437192
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'll be honest: I won't invest time into sysusers as I believe it's effectively a dead end for us now in Nixpkgs and I believe you should use Userborn instead. This doesn't mean we shouldn't merge this but just that I won't invest time in it.

I think it's probably best to have a wider discussion about this, as this change is mostly a fix, but I do find the systemd tooling to provide nice features and integration that is just hard to chase for a more first party (to NixOS) tool such as userborn, for example sysusers integrates with systemd credentials quite well. That of course isn't to say that userborn is doing things in a way that is more akin to what a NixOS user would expect, I am personally using userborn on my own machines.
