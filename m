From: "Uzlkav" <Uzlkav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentestability: init at 0.0.1
Date: Mon, 20 Jul 2026 07:18:03 +0000
Message-ID: <540249.c5019718810@nixpkgs.nixlore.dev>
In-Reply-To: <540249@nixpkgs.nixlore.dev>
References: <540249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540249#issuecomment-5019718810
X-GitHub-Login: Uzlkav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This particular package is far too new to be included in nixpkgs, but some general advice if you want to contribute:
- Please use the pull request template, and read the documents linked in it. It is not optional, and it is very helpful for you as a contributor and others as reviewers if you read and follow the guidelines.
- New packages _must_ have a maintainer (one example of something explained in the contributing guidelines)

And some things specific to this pr:
> Built the package via callPackage against a pinned nixpkgs (24.11)

The current nixpkgs is 26.05, and you should probably be building against that.

> I do not have a local nixpkgs checkout, so I have not run nixpkgs-review

If the size of the repo with full history is a concern, you can do a clone with `--depth=1`. I'm fairly sure this wouldn't cause any problems. (You probably do have a checkout, though, since that's the simplest way to make the changes that end up in a pr)
