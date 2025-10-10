From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fstrim: enable Persistent and RandomizedDelaySec
Date: Fri, 10 Oct 2025 18:29:12 +0000
Message-ID: <448477.c3391717650@nixpkgs.nixlore.dev>
In-Reply-To: <448477@nixpkgs.nixlore.dev>
References: <448477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448477#issuecomment-3391717650
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > they could do `systemd.services.fstrim.serviceConfig.Persistent = lib.mkForce false`.
> 
> Couldn't we set it as `systemd.services.fstrim.serviceConfig.Persistent = lib.mkDefault true` in the module, so that users don't need to use `lib.mkForce`?
> 
> Aside that IMHO its a good idea to flip the default, tho i also see that we should not replicate all options in the modules.



> > they could do `systemd.services.fstrim.serviceConfig.Persistent = lib.mkForce false`.
> 
> Couldn't we set it as `systemd.services.fstrim.serviceConfig.Persistent = lib.mkDefault true` in the module, so that users don't need to use `lib.mkForce`?
> 
> Aside that IMHO its a good idea to flip the default, tho i also see that we should not replicate all options in the modules.

Makes sense, should I also set AccuracySec and RandomizedDelaySec matching the upstream config?
