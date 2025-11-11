From: "jcorbalanm" <jcorbalanm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] notion-appimage: init at version 4.23.0
Date: Tue, 11 Nov 2025 22:24:02 +0000
Message-ID: <460767.c3518940850@nixpkgs.nixlore.dev>
In-Reply-To: <460767@nixpkgs.nixlore.dev>
References: <460767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460767#issuecomment-3518940850
X-GitHub-Login: jcorbalanm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Updated an squashed to comply with commit conventions.
> 
> There should be a separate commit `maintainers: add jcorbalanm`.
> 
> > Notion itself does not provide a Linux binary. Repackaging for Linux is above my capabilities.
> 
> Can't we use [jcorbalanm/notion-appimage@`main`/build.sh](https://github.com/jcorbalanm/notion-appimage/blob/main/build.sh?rgh-link-date=2025-11-11T22%3A14%3A04Z) to do the repackaging?

We could do that, along with https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=notion-app-electron shouldn't be too hard, but i have never packaged anything and seemed a bit steep for me. Also the fact that darwin and linux would build differently. I'm sorry if I am complicating things with an AppImage.
