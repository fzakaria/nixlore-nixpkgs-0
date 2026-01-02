From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/mediawiki: users systematically logged out when settings are updated
Date: Fri, 02 Jan 2026 22:41:35 +0000
Message-ID: <476338.c3706393315@nixpkgs.nixlore.dev>
In-Reply-To: <476338@nixpkgs.nixlore.dev>
References: <476338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476338#issuecomment-3706393315
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't want to do custom things to the database. That will be hard to maintain in the future.

In this case, another possibility appears to be to change the update script to not clear the user session, (a.k.a those that start by "mediawiki:MWSession:"*) (A bit of searching in the wikimedia Phabricator show no ticket about that, thought I’m not familiar with phabricator)

Apparently, there is also the possibility to use Kask with RestBagOStuff as a stash/cache, but that appears to be quite heavy and unecessary.
