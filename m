From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teams/nix: clarify relation to Nix team
Date: Sat, 10 Jan 2026 22:32:50 +0000
Message-ID: <478834.c3733632495@nixpkgs.nixlore.dev>
In-Reply-To: <478834@nixpkgs.nixlore.dev>
References: <478834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478834#issuecomment-3733632495
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This team was flagged as apparently having external membership criteria.
> 
> Hm, what's the reasoning behind that? I'm not sure what criteria that would be.

The comment above `lib.teams.nix` clearly said that the membership criterium for the Nixpkgs team is membership in the @NixOS/nix-team right now. And that team is managed externally (to Nixpkgs). If it was managed internally to Nixpkgs, essentially every committer could appoint new members to the team (by merging their addition). This is not the case for the @NixOS/nix-team.

Hopefully that clarifies why the @NixOS/nix-team is considered to have "external membership criteria"?
