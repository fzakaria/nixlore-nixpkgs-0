From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] solo2-cli: 0.2.2 -> 0.3.0-unstable-2026-08-20, add maintainer
Date: Thu, 29 Oct 2026 03:52:59 +0000
Message-ID: <578605.c6487432776@nixpkgs.nixlore.dev>
In-Reply-To: <578605@nixpkgs.nixlore.dev>
References: <578605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578605#issuecomment-6487432776
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the review and merge.

> Looks good - it might be worth setting `buildAndTestSubdir` to avoid building everything in the workspace, but tbh it only takes like 1.5 minutes to build and test anyway.

I do not think that this is necessary as the upstream `Cargo.toml` [sets `cli` as the default workspace member](https://github.com/solokeys/solo2/blob/45311f0b6761187d409ea3e7ea34f896810eb156/Cargo.toml#L19-L26) as the default member of the workspace.
