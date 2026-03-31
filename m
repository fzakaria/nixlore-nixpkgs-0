From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42), redux
Date: Tue, 31 Mar 2026 05:12:48 +0000
Message-ID: <500271.c4159939188@nixpkgs.nixlore.dev>
In-Reply-To: <500271@nixpkgs.nixlore.dev>
References: <500271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500271#issuecomment-4159939188
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, because the default version is currently 2.3. And the defaults will be overridden when building for 2.4.
> 
> And you can't override in all-packages.nix for /package.nix because it upsets CI, so we have to provide default for 2.3.

Understood. But something seems to still not be wired up correctly somewhere. I had to add `dovecot_pigeonhole` to `environment.systemPackages` to make `doveconf` accept my 2.4 config. I'm using the current version of this PR ...

Edit: Okay, seems that I always had been doing this but removed it during the transition to 2.4. and somehow forgot about it. Nevermind.
