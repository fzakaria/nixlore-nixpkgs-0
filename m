From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polarity: latest-unstable-2025-10-30 -> latest-unstable-2025-11-06
Date: Fri, 07 Nov 2025 12:15:35 +0000
Message-ID: <459398.c3502231897@nixpkgs.nixlore.dev>
In-Reply-To: <459398@nixpkgs.nixlore.dev>
References: <459398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459398#issuecomment-3502231897
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> why did the permissions change here? 👀

Background for this can be found in https://github.com/NixOS/nixpkgs/pull/451168#issuecomment-3467306433. TLDR: It's the only way for us to quickly retract maintainer rights from someone, by removing them from the GitHub maintainers team as a single source of truth. Previously, such a change would have to propagate all target branches first.

In your case, you likely missed the invite to the nixpkgs-maintainers team, when you became maintainer. You can re-request the invite, see here for details: https://github.com/NixOS/nixpkgs/tree/master/maintainers#tools-for-maintainers
