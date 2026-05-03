From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polymc: init at 8.2-unstable-2026-10-29
Date: Sun, 03 May 2026 08:11:17 +0000
Message-ID: <461881.c4365723823@nixpkgs.nixlore.dev>
In-Reply-To: <461881@nixpkgs.nixlore.dev>
References: <461881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461881#issuecomment-4365723823
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > > Please fix the remaining checks failures.
> > >
> > >
> > > Roger. Keep in mind that the package `polymc` will not be usable till #510526 is merged onto master.
> > > `polymc-unwrapped` should still work, however.
> >
> >
> > @MattSturgeon said this can be merged without `__structuredAttrs=true` in this case [#510425 (comment)](https://github.com/NixOS/nixpkgs/pull/510425#discussion_r3176070870)
>
> There is still some obvious issues with CI and using `with lib`. I would doubt it will be merged unless fixing that and then merging.

https://github.com/user-attachments/assets/c024cd83-b348-49fe-b3b4-0634a4fbcf4c
