From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromGitHub: add archiveReproducibilityWorkaround option
Date: Thu, 28 Aug 2025 23:12:23 +0000
Message-ID: <428377.c3235210314@nixpkgs.nixlore.dev>
In-Reply-To: <428377@nixpkgs.nixlore.dev>
References: <428377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428377#issuecomment-3235210314
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm just scared of this PR in general. `export-subst` is pretty cursed. Archives which depend on it are cursed.

I would prefer (in general) that these sorts of features are turned off at some high level, and then when that choice to opt out becomes a problem, we make a specific fetcher for the specific problem at hand. That causes me much less fear.
