From: "scottstephens" <scottstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tpm2: Documentation changes
Date: Wed, 27 May 2026 20:55:15 +0000
Message-ID: <509127.c4558594005@nixpkgs.nixlore.dev>
In-Reply-To: <509127@nixpkgs.nixlore.dev>
References: <509127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509127#issuecomment-4558594005
X-GitHub-Login: scottstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the input! 

Just for background info, my recommendation was based primarily on
* the [abrmd README](https://github.com/tpm2-software/tpm2-abrmd/blob/master/README.md#tpm2-abrmd-vs-in-kernel-rm).
> For the short term we're recommending that developers stick to using the tabrmd as the default to get the most stable / widest possible support.

* The [tpm2-tools documentation](https://tpm2-tools.readthedocs.io/en/latest/INSTALL/): 
> To enable the new userspace resource manager, one must get tpm2-tabrmd (**recommended**).

Based on those sources I chose tabrmd for my personal use, and it's mostly worked.

However, I can see that you're right that abrmd is getting less updating than the kernel resource manager, and see some second-hand indications that abrmd may be obsolete at this point. 

I think my inclination is to try to confirm that the kernel resource manager is the current best option, and then change the recommendation to that. To that end I've send a [request to the tpm2 software mailing list](https://lore.kernel.org/tpm2/CABppgTcx=Q62MZDm8xKYTZspwAH16vx47B4vVt84Nzjif8ZFvw@mail.gmail.com/T/#u). We'll see if we can get an authoritative answer.
