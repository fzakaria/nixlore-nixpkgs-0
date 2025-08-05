From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .devcontainer: nixfmt-rfc-style -> nixfmt
Date: Tue, 05 Aug 2025 19:29:47 +0000
Message-ID: <430330.c3156334137@nixpkgs.nixlore.dev>
In-Reply-To: <430330@nixpkgs.nixlore.dev>
References: <430330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430330#issuecomment-3156334137
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait is devcontainer using the in-tree version of Nixpkgs? Because if it's not doing that, then this PR shouldn't be done, because out-of-tree version of Nixpkgs still sometimes have nixfmt pointing at the classic version, see https://github.com/NixOS/nixpkgs/issues/425583
