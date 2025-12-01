From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] config, fetchNpmDeps: add npmRegistryOverrides
Date: Mon, 01 Dec 2025 14:30:38 +0000
Message-ID: <447451.c3596843788@nixpkgs.nixlore.dev>
In-Reply-To: <447451@nixpkgs.nixlore.dev>
References: <447451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447451#issuecomment-3596843788
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ConnorBaker please be careful to not merge `fixup! ...` commits as is. They should be squashed into the respective commits before merge. Happened here and on #448561.

@balsoft it's probably for the better to not even create fixups in the first place. You can amend the respective commits directly - as long as you're not doing a rebase on a different base commit at the same time, GitHub's UI will allow us to see the difference on a force push easily.
