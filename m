From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lnreader: init at 1.0
Date: Fri, 13 Feb 2026 15:06:26 +0000
Message-ID: <490109.c3897705428@nixpkgs.nixlore.dev>
In-Reply-To: <490109@nixpkgs.nixlore.dev>
References: <490109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490109#issuecomment-3897705428
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also I suggest going through [quick-start-to-adding-a-package](https://github.com/NixOS/nixpkgs/tree/master/pkgs?rgh-link-date=2026-02-13T14%3A44%3A24Z#quick-start-to-adding-a-package) to see if you package is okay to add to nixpkgs.

> Hi! I've squashed the commits as requested.

You still need to fix the title to our commit standards. Which is `lnreader: init at 1.0`.

>
> Regarding the version: The current version is 1.0, not 1.1.19. The only release tag I have is `version` which corresponds to v1.0 ([Yujonpradhananga/CLI-PDF-EPUB-reader@`version` (release)](https://github.com/Yujonpradhananga/CLI-PDF-EPUB-reader/releases/tag/version)).
>
> I'm not sure where 1.1.19 came from - could you clarify? If you'd prefer I create a new v1.1.19 release, I'm happy to do that.
>
Sorry I was looking at the wrong resource... Excuse me for that mistake.

> Also, regarding maintainers: I'd like to maintain this package. Should I add myself to maintainers/maintainer-list.nix in this PR?

Yes and make it a separate commit like `maintainers: add <handle>` for adding yourself as a maintainer.
