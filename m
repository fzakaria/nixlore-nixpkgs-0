From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gerrit: Enable RemoveIPC hardening in service config
Date: Thu, 23 Oct 2025 06:21:17 +0000
Message-ID: <449210.c3435350894@nixpkgs.nixlore.dev>
In-Reply-To: <449210@nixpkgs.nixlore.dev>
References: <449210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449210#issuecomment-3435350894
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I don't see the point. It's already implied because of `DynamicUser=yes`.
> 
> The intention is just to document that it's enabled. Should I rephrase the description?

I'd actually prefer not setting options that are implied by others.

NoNewPrivileges= and RestrictSUIDSGID= are also implied by DynamicUser=yes.

We also have them in here (even though they don't do anything, and removing them won't have an effect).

This should probably be consistent across nixpkgs. Is there any discussion around how to handle things like this? I remember having some discussion about this with @aanderse a few years ago?
