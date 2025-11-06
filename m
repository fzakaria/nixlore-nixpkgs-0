From: "Peronia" <Peronia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Immich: Problems with machine-learning
Date: Thu, 06 Nov 2025 18:56:50 +0000
Message-ID: <459159.c3498935023@nixpkgs.nixlore.dev>
In-Reply-To: <459159@nixpkgs.nixlore.dev>
References: <459159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459159#issuecomment-3498935023
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. I'm running an immich server with same settings and version on Debian using docker. Face recognition works there, not in nix. I'm using also the same models there.
----------------------------------------

06.11.2025 18:32:58 dotlambda ***@***.***>:

> 
>      [Bild]*dotlambda* left a comment (NixOS/nixpkgs#459159)[https://github.com/NixOS/nixpkgs/issues/459159#issuecomment-3498513336]
>     
> 
> dir -p failed for path /var/empty/.config/matplotlib: [Errno 1] Operation not permitted: '/var/empty/.config'
> 
> That's normal and not a concern: immich-app/immich#3821[https://github.com/immich-app/immich/issues/3821]
> 
> Also I read, that when I omit the option *services.immich.settings* I can use the UI for configuration. Maybe this is not valid for machine-learning?
> 
> That's fine. Machine learning configuration is no different.
> 
> The other options I configured via UI. I'm using thie CLIP-Model *XLM-Roberta-Large-Vit-B-16Plus* and *antelopev2*.
> 
> I suspect this to be causing your issue bu I don't know. Doesn't seem to be related to NixOS.
> 
> —
> Reply to this email directly, view it on GitHub[https://github.com/NixOS/nixpkgs/issues/459159#issuecomment-3498513336], or unsubscribe[https://github.com/notifications/unsubscribe-auth/AF7DXB4GIQTN7Z43EID7UVL33OA3TAVCNFSM6AAAAACLKZGBROVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMZTIOJYGUYTGMZTGY].
> You are receiving this because you authored the thread.
> [Verfolgungsbild][https://github.com/notifications/beacon/AF7DXBYCP4GGZ2VPMKEV7IL33OA3TA5CNFSM6AAAAACLKZGBROWGG33NNVSW45C7OR4XAZNMJFZXG5LFINXW23LFNZ2KUY3PNVWWK3TUL5UWJTWQQ4J3Q.gif]
>
