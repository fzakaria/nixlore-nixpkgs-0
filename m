From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] buildEnv: support fixed-point arguments
Date: Tue, 04 Nov 2025 15:02:32 +0000
Message-ID: <432957.c3486431930@nixpkgs.nixlore.dev>
In-Reply-To: <432957@nixpkgs.nixlore.dev>
References: <432957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432957#issuecomment-3486431930
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The error is caused by a package `ronin` having `meta.identifiers`, which is unrelated to this PR.
> 
> Why do you believe this is not related? I don't see it anywhere else.

I'll drop the meta-related changes in this PR and try again.

BTW, the build-tex-env.nix is much hackier than I thought. I'll drop those changes, too.
