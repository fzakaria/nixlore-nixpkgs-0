From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] treewide: Bun vendoring hash unification
Date: Tue, 01 Dec 2026 03:14:12 +0000
Message-ID: <589506.c7299490289@nixpkgs.nixlore.dev>
In-Reply-To: <589506@nixpkgs.nixlore.dev>
References: <589506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589506#issuecomment-7299490289
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After reading the discussion in #587973, I’m not sure this approach to unifying Bun vendoring is the right trade-off, given the impact on bundle size and Hydra caching. I’m closing this PR for now and will open a new one if I find a better approach.
