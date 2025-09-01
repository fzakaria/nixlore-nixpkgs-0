From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/glitchtip: fix sourcemap uploads, add stateDir option
Date: Mon, 01 Sep 2025 14:57:21 +0000
Message-ID: <438957.c3242661268@nixpkgs.nixlore.dev>
In-Reply-To: <438957@nixpkgs.nixlore.dev>
References: <438957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438957#issuecomment-3242661268
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we also change https://github.com/Defelo/nixpkgs/blob/push-srvuvkyyrvln/nixos/modules/services/web-apps/glitchtip.nix#L282 to stateDir?

Removed it now since I don't think there is any value in setting it at all. Not sure why this was set in the first place, I think I just copied that from the original PR.
