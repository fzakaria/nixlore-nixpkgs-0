From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/kanidm: add mail-sender options and service
Date: Tue, 17 Nov 2026 11:40:18 +0000
Message-ID: <589462.c6946997500@nixpkgs.nixlore.dev>
In-Reply-To: <589462@nixpkgs.nixlore.dev>
References: <589462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589462#issuecomment-6946997500
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What i've used locally is https://gist.github.com/herbetom/d2ba175a5959c8172f13d91cd8f70618

Oh, I forgot about LoadCredential, should probably use that if we stick with this approach, but otherwise that is basically identical to what I've done here secrets-wise.

> i generally would prefer to use a DynamicUser approach. Hardcoding Users, if that isn't required, always seems weird to me.

You'll have to take that up with the module's maintainers (and/or in a separate PR) as that's what they've done for all the other services here. Also see here: https://github.com/NixOS/nixpkgs/blob/9f044d2a6665be6379b97ce4a5b7e0f44c376dd9/nixos/modules/services/security/kanidm.nix#L115-L116
