From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stellarium, qt6Packages.qxlsx: fix build and migrate stellarium to pkgs/by-name
Date: Sun, 26 Oct 2025 18:16:10 +0000
Message-ID: <454427.c3448746077@nixpkgs.nixlore.dev>
In-Reply-To: <454427@nixpkgs.nixlore.dev>
References: <454427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454427#issuecomment-3448746077
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor Thank you for the feedback.
> > stellarium: migrate to pkgs/by-name
> > 
> > * Added a patch so that `Qt6.GuiPrivate` is available when using
> >   `qxlsx` when Qt6.10 is used, else the build fails.
> 
> IMHO, that really should be _two_ commits. (pkgs/by-name commits should be non-functional changes.)

I have split out the migration into its own commit.
