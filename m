From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodejs: fix checkPhase with `sandbox=relaxed` on Darwin
Date: Sun, 31 Aug 2025 17:45:14 +0000
Message-ID: <425699.c3240300400@nixpkgs.nixlore.dev>
In-Reply-To: <425699@nixpkgs.nixlore.dev>
References: <425699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425699#issuecomment-3240300400
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, e2e16175ffdf builds fine on my local machine. I can reproduce the failure if I comment out `++ gypPatches` here though: https://github.com/NixOS/nixpkgs/blob/staging-next/pkgs/development/web/nodejs/v22.nix#L56
