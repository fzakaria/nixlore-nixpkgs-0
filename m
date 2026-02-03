From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] helix: build tree-sitter grammars from source
Date: Tue, 03 Feb 2026 13:42:21 +0000
Message-ID: <452275.c3841407482@nixpkgs.nixlore.dev>
In-Reply-To: <452275@nixpkgs.nixlore.dev>
References: <452275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452275#issuecomment-3841407482
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think that improves anything here. Now that's just an [extra layer of indirection](https://github.com/SigmaSquadron/nixpkgs/blob/3562403503f705f700bcbd9b1c1bae1c6641f519/pkgs/build-support/fetchcodeberg/default.nix) which goes `fetchFromCodeberg` -> `fetchFromGitea` -> `fetchFromGithub` and still lands at output like

We can improve on that by having an internal attribute that is overridden by `fetchFromGitea`, `fetchFromCodeberg` and `fetchFromForgejo` that specifies the function name for that error message.
