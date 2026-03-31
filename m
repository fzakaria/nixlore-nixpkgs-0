From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: Expose desktop item in `passthru`
Date: Tue, 31 Mar 2026 16:19:19 +0000
Message-ID: <504752.c4163834259@nixpkgs.nixlore.dev>
In-Reply-To: <504752@nixpkgs.nixlore.dev>
References: <504752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504752#issuecomment-4163834259
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This change doesn't make sense to me.
> 
> `passthru` is useful when you want to expose something as an attribute, without it being part of the derivation's actual build args.
> 
> What you are doing here is effectively a no-op change, as `desktopItem` is used in the build of this derivation anyway.
> 
> You can already access the desktop file using `discord.desktopItem` without the changes in this PR.

I could have sworn I checked this already, but I must've missed it. Thank you for the correction!
