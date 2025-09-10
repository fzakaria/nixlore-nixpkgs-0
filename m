From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] delve: unpin from go 1.25
Date: Wed, 10 Sep 2025 18:36:50 +0000
Message-ID: <441695.c3276095827@nixpkgs.nixlore.dev>
In-Reply-To: <441695@nixpkgs.nixlore.dev>
References: <441695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441695#issuecomment-3276095827
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Fixes [cachix/devenv#2138](https://github.com/cachix/devenv/issues/2138)
> 
> 
> 
> This does not really fix the issue, we will have the same problem when go 1.26 is released. The downstream project should still change their code to adapt to this.

Well, we might not need to pin delve to a newer version for the next release, was a bit of a special situation with the dwarf v5 change, but in general I agree they should fix the language module properly to handle any go module overrides.
