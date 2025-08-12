From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix_2_3: drop and raise minver to 2.18
Date: Tue, 12 Aug 2025 10:29:47 +0000
Message-ID: <428076.c3178746435@nixpkgs.nixlore.dev>
In-Reply-To: <428076@nixpkgs.nixlore.dev>
References: <428076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428076#issuecomment-3178746435
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We can then still discuss in a follow up:
> 
> * Do we want to keep or replace the concept of "minver"?
> 
> * If we keep "minver": Do we need to Eval _with the exact minimum version_, at least sometimes?

The follow up with my proposal on how to evolve "minver" towards a feature-based approach is in #433057.

Also two more PRs with cleanups possible after bumping minver: #433055 and #433056.
