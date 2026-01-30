From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pycrdt: 0.12.44 -> 0.12.45
Date: Fri, 30 Jan 2026 23:38:47 +0000
Message-ID: <485204.c3826459228@nixpkgs.nixlore.dev>
In-Reply-To: <485204@nixpkgs.nixlore.dev>
References: <485204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485204#issuecomment-3826459228
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > `"exceptiongroup; python_version<'3.11'"`
> >
> >
> > I've seen that, but wasn't sure if we should bother with python<=3.10 versions as we currently only recurse into 3.13 and 3.14.
>
> We should set disabled then.

I added the dependency.
