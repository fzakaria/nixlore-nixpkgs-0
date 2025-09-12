From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace "yes" else "no" usages to lib.boolToYesNo
Date: Fri, 12 Sep 2025 15:20:13 +0000
Message-ID: <442387.c3285701498@nixpkgs.nixlore.dev>
In-Reply-To: <442387@nixpkgs.nixlore.dev>
References: <442387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442387#issuecomment-3285701498
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Also remove some with lib; usages along the way
> 
> This will be hard to review, because it will need to be looked through manually...
> 
> You should really split these things up into multiple commits. In this PR you should probably leave all unrelated changes out. The best way for treewides is to provide a script to reproduce the change.

ok i will remove with lib; refactorings.
I am not using scripts, this is manual refactor
