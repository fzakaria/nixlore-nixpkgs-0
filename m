From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] biff: rename to bttf, init at 0.1.4
Date: Fri, 29 May 2026 18:43:15 +0000
Message-ID: <525261.c4578692980@nixpkgs.nixlore.dev>
In-Reply-To: <525261@nixpkgs.nixlore.dev>
References: <525261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525261#issuecomment-4578692980
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> - more maintainer is always an absolut win for everyone! But would need the agreement of impacted persons
>
> - removing or alias biff <-> bttf could be a problem because biff was frozen/eol with 0.1.1 in Nov 7, 2025, bttf is already moving fast with 0.1.4 now and  breaking changes/behavior regarding date localization and ENV LANG output, could lead to headaches and questions
>
> - providing in nixos biff versions & features that are unknown @ upstream/owner ?
>
> - will update licenses and maintainers update asap, thanks @ all for the input!

You could remove biff derivation and set an alias biff->bttf. People using biff would just start using bttf.

That wouldn't cause any problem if bttf is backwards compatible with biff.

However, I don't know if this is standard and/or allowed practice in nixpkgs.
