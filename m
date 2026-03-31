From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42), redux
Date: Tue, 31 Mar 2026 14:12:02 +0000
Message-ID: <500271.c4162958372@nixpkgs.nixlore.dev>
In-Reply-To: <500271@nixpkgs.nixlore.dev>
References: <500271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500271#issuecomment-4162958372
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, because the default version is currently 2.3. And the defaults will be overridden when building for 2.4.
> 
> And you can't override in all-packages.nix for /package.nix because it upsets CI, so we have to provide default for 2.3.

Right, but this can actually be removed now since this change set makes 2.4 the default.

(I don’t even think this worked before since the ? fallback expr is only picked when the attr on the left side isn’t present to my knowledge)
