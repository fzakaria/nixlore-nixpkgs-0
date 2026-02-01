From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdsfactory: 9.20.1 -> 9.32.1; python313Packages.kfactory: 2.0.0 -> 2.3.0
Date: Sun, 01 Feb 2026 23:59:49 +0000
Message-ID: <485393.c3832323051@nixpkgs.nixlore.dev>
In-Reply-To: <485393@nixpkgs.nixlore.dev>
References: <485393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485393#issuecomment-3832323051
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Please rebase.
> 
> Done. I'm still finding out how to upgrade python313Packages.gdsfactory, python313Packages.kfactory and python313Packages.klayout, since they are so deeply related.

As @drupol already said, if several changes **absolutely need** to happen simultaneously, then you should gather them in a single PR.
If it's just a matter of order though, ask for review on the first PR (which should pass all the checks ofc) and leave the others as drafts mentioning the PRs it depends on.
