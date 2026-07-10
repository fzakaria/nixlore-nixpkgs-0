From: "Jack-Works" <Jack-Works@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodejs_24: fd tracking warnings ("opened in unmanaged mode twice") on aarch64-darwin due to libcxx 21 change
Date: Fri, 10 Jul 2026 03:54:19 +0000
Message-ID: <536039.c4931827290@nixpkgs.nixlore.dev>
In-Reply-To: <536039@nixpkgs.nixlore.dev>
References: <536039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536039#issuecomment-4931827290
X-GitHub-Login: Jack-Works
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, nodejs_26 is not affected, see the explainer in the OP for more details. If you're seeing issues, you're either unknowingly using nodejs_24, or seeing another (likely unrelated) error.

You are correct! I found my `pnpm` is installed by `corepack`, which uses `nodejs` package (24). I need to override it with nodejs_26.

> FYI there's no such thing as a staging channel, at least not in the [official channels](https://status.nixos.org/).

Yes, I mean the staging git branch.
