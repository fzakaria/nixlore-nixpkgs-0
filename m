From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: switch buildPythonApplication packages to use finalAttrs
Date: Sat, 07 Feb 2026 05:39:52 +0000
Message-ID: <487735.c3863654124@nixpkgs.nixlore.dev>
In-Reply-To: <487735@nixpkgs.nixlore.dev>
References: <487735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487735#issuecomment-3863654124
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those seem to be the only two instances of `finalAttrs.dependencies`.

It's fixable by replacing `dependencies` with `propagatedBuildInputs`, as there's a few other `pythonPaths` that use `propagatedBuildInputs` and it evals fine.
