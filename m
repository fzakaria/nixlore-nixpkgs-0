From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] top-level/all-packages: remove overwriting by-name callPackage
Date: Mon, 20 Oct 2025 19:43:28 +0000
Message-ID: <453948.c3423485027@nixpkgs.nixlore.dev>
In-Reply-To: <453948@nixpkgs.nixlore.dev>
References: <453948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453948#issuecomment-3423485027
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would like to see the changes in “by-name/various: move default values to override interface”, “by-name/various: use scopes as arguments”, “aegisub: remove overrides from all-package.nix”, and “by-name/various: move overrides to package.nix” consistently move the overrides into a `let … in …` in `package.nix` rather than adjusting all the references in the files.

Will look into these things tomorrow, but I addressed all other feedback, so far.
