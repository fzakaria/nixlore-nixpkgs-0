From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/pinned: update
Date: Fri, 24 Oct 2025 08:58:41 +0000
Message-ID: <450451.c3441949223@nixpkgs.nixlore.dev>
In-Reply-To: <450451@nixpkgs.nixlore.dev>
References: <450451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450451#issuecomment-3441949223
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That said, CI seems to be confused by having the reformat and update in a single commit:
> 
> > Note: Please make sure to update ci/pinned.json separately from changes to other packages.

This should normally be based on rebuilds, but I don't see any. Will have to look into this, I don't want to bypass the checks, before I understand what's going on.
