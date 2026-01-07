From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Revert "python3Packages.dataset: use sqlalchemy_1_4"
Date: Wed, 07 Jan 2026 08:05:50 +0000
Message-ID: <477562.c3717743748@nixpkgs.nixlore.dev>
In-Reply-To: <477562@nixpkgs.nixlore.dev>
References: <477562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477562#issuecomment-3717743748
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I thought you argued against this approach.

Right, that was in https://github.com/NixOS/nixpkgs/issues/404946#issuecomment-3224060807, which was implemented in https://github.com/NixOS/nixpkgs/pull/444420. This technically only applies to by-name packages, not python-modules - but that was the case for the earlier guideline as well.

I'd say outside of by-name both is fine, but I don't think "because only unversioned attributes may be included in dependencies." is a sufficient reason / motivation for this kind of change - there is no such hard requirement.

Edit: The above was written purely from the by-name perspective. By looking at the original PR, I found the comment referring to the python manual at https://nixos.org/manual/nixpkgs/stable/#contributing-guidelines, which clearly states that this is not allowed for python. It would help to link such information in the PR body directly.
