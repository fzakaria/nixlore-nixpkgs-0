From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] uriparser: 0.9.9 -> 1.0.0
Date: Sun, 28 Dec 2025 01:58:19 +0000
Message-ID: <474698.c3694369622@nixpkgs.nixlore.dev>
In-Reply-To: <474698@nixpkgs.nixlore.dev>
References: <474698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474698#issuecomment-3694369622
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at [the changelog](https://github.com/uriparser/uriparser/blob/uriparser-1.0.0/ChangeLog), I don't see any breaking changes. They bump the .so name because they added some new functionality, but we have to rebuild all dependents anyways, so it's not really breaking, I think? Unless a user hardcoded the .so name somewhere (in which case, do we consider changing the .so name breaking)?
