From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] build-support/php: improve PHP builder stability
Date: Mon, 10 Nov 2025 09:17:13 +0000
Message-ID: <459254.c3510368918@nixpkgs.nixlore.dev>
In-Reply-To: <459254@nixpkgs.nixlore.dev>
References: <459254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459254#issuecomment-3510368918
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @onny I need to update the `hmr_enabler`'s `vendorHash` attribute. How to you trigger a build?
> 
> you could try building `nextcloud32Packages.apps.hmr_enabler`

It worked, thanks. Now, I would like to understand why you added `composerNoDev = false` ?
