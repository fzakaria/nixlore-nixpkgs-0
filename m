From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] marksman: 2024-12-18 -> 2025-11-30
Date: Wed, 26 Nov 2025 22:18:40 +0000
Message-ID: <465158.c3583400206@nixpkgs.nixlore.dev>
In-Reply-To: <465158@nixpkgs.nixlore.dev>
References: <465158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465158#issuecomment-3583400206
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @komar007, nice first contribution. Two things I would add is implementing `finalAttrs` and also replacing the `tests.version` with `versionCheckHook` - you can find a bunch of examples in my recent PRs.
