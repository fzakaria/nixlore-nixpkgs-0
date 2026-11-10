From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/less: refactor PAGER out of nixos/environment
Date: Tue, 10 Nov 2026 00:10:41 +0000
Message-ID: <580229.c6754999981@nixpkgs.nixlore.dev>
In-Reply-To: <580229@nixpkgs.nixlore.dev>
References: <580229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580229#issuecomment-6754999981
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I understand this correctly, I should also ask [@mdaniels5757](https://github.com/mdaniels5757) and [@yzhou216](https://github.com/yzhou216) for a review of the changes, since they are the maintainers of the related package?

The suggestion LGTM.  The real question is if the hunks changing less.nix should be in its own commit, which I don't think so, because it's a single move of `PAGER`, and splitting it would leave a broken intermediate commit.
