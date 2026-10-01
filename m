From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Simplify and document team creation
Date: Thu, 01 Oct 2026 22:45:04 +0000
Message-ID: <569160.c5942177405@nixpkgs.nixlore.dev>
In-Reply-To: <569160@nixpkgs.nixlore.dev>
References: <569160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569160#issuecomment-5942177405
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In order for a team to be visible to CI in Nixpkgs, eligible to be requested for review, etc, it must have _some_ permissions on the Nixpkgs repo (usually `triage` is the minimal role). Either that's granted explicitly to the team, or via a relationship with another team like `nixpkgs-maintainers` (which itself only exists as a team to allow its members to be requestable for review). Either way, we need an org-owner or a `nixpkgs-maintainers` team-maintainer.
