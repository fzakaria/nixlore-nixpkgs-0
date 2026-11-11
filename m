From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elmPackages: add tests for elm compiler and related tooling
Date: Wed, 11 Nov 2026 09:11:32 +0000
Message-ID: <586525.c6791849738@nixpkgs.nixlore.dev>
In-Reply-To: <586525@nixpkgs.nixlore.dev>
References: <586525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586525#issuecomment-6791849738
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

90k loc seems to be a bit excesive for something like this. Did you really meant to commit generated code for elm-syntax etc? It doesn't look like something that belongs to the repository.

I'm not sure if this was AI assisted - if it was you should disclose this but there are also commits have suspicious messages "elmPackages: merge branch 'nixos-unstable' for 0.19.2 update". I don't think we should have merge commits in this branch. Rather this should be rebased onto a base on top of which this is based.
