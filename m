From: "zh4ngx" <zh4ngx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beeper: 4.2.630 -> 4.2.653
Date: Wed, 01 Apr 2026 21:48:50 +0000
Message-ID: <501296.c4173164119@nixpkgs.nixlore.dev>
In-Reply-To: <501296@nixpkgs.nixlore.dev>
References: <501296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501296#issuecomment-4173164119
X-GitHub-Login: zh4ngx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Hi @zh4ngx. Do I need to do something else?
> > Regarding the PR, I am sorry for blocking the automatic updates. Did not know there was an weekly automatic update script.
> 
> Nope, let's have @NickCao take a look and merge

Wait sorry, yes you need to fix the commit message format. Take a look at the guidelines for commits: https://github.com/NixOS/nixpkgs/blob/813ee5fab462f94431fb81a4d8c16cad21fb6395/CONTRIBUTING.md#commit-conventions

what you should probably do is just squash those into a single commit that bumps the version. the version bump needs to be accompanied by the `css` fix anyway so might as well combine them.
