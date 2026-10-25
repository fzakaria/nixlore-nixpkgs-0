From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mutmut: Enable structured attributes and strict dependencies
Date: Sun, 25 Oct 2026 12:37:14 +0000
Message-ID: <578438.c6397724013@nixpkgs.nixlore.dev>
In-Reply-To: <578438@nixpkgs.nixlore.dev>
References: <578438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578438#issuecomment-6397724013
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both `__structuredAttrs` and `strictDeps` are enabled by default for python packages and there is [an effort](https://github.com/NixOS/nixpkgs/pull/564651) to warn on and remove redundantly set flags.
This PR doesn't change anything and can be closed. Thanks for the effort here and your other related PRs though.
