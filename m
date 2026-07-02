From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] installIconsHook: init
Date: Thu, 02 Jul 2026 06:09:33 +0000
Message-ID: <527753.c4862716026@nixpkgs.nixlore.dev>
In-Reply-To: <527753@nixpkgs.nixlore.dev>
References: <527753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527753#issuecomment-4862716026
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'm not exactly sure of what name we'd want for this one, but we probably want some key for the nonstandard (EDIT: as in unusual, they are spec compliant) icons that live directly in $out/share/icons/.png
> 
> I do not see anywhere the freedesktop page talks about these icons, and they are weird, so I think it is fine not to support them with this automation. If a package wants to put them in a non-recommended path they can do it themselves.

It *is* the recommended place, for oddly sized or large icons (ie. 1024x1024) See https://github.com/NixOS/nixpkgs/issues/428824#issuecomment-4255463416 for context, poor initial wording on my part
