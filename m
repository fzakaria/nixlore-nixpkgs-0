From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release 26.05] peertube: 8.2.4 -> 8.3.1;
Date: Fri, 09 Oct 2026 14:51:57 +0000
Message-ID: <568218.c6083340519@nixpkgs.nixlore.dev>
In-Reply-To: <568218@nixpkgs.nixlore.dev>
References: <568218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568218#issuecomment-6083340519
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we somehow make nixpkgs users aware of the manual migration steps they need to do?
> 
> > Nixpkgs Release Notes
> > 
> > * [ ]  Package update: when the change is major or breaking.

The best approach is to backport security patch to version 8.2 . Bumping incompatible version in stable should be only last option. But it really depends on whether we are able to find and apply required patch. If not, it will be better to upgrade rather than having insecure version in stable.
