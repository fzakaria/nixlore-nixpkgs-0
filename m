From: "brianmcgillion" <brianmcgillion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook-footnote: 0.1.1 -> 0.2.0
Date: Mon, 01 Dec 2025 03:05:58 +0000
Message-ID: <466698.c3594332305@nixpkgs.nixlore.dev>
In-Reply-To: <466698@nixpkgs.nixlore.dev>
References: <466698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466698#issuecomment-3594332305
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This bump primarily fixes the preprocessor changes in mdbook 0.5, https://github.com/daviddrysdale/mdbook-footnote/commit/3652e993f503e5915d9d85e09a542fd2ee91b405#diff-beda42571c095172ab63437d050612a571d0d9ddd3ad4f2aecbce907a9b7e3d0R28

That was reverted here:
https://github.com/NixOS/nixpkgs/pull/465261

so, although the PR looks fine. I am not sure it is ok to merge?
