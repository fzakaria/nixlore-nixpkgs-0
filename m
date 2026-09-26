From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elmPackages.elm-watch: init at 1.2.6
Date: Sat, 26 Sep 2026 19:55:35 +0000
Message-ID: <515825.r5327205692@nixpkgs.nixlore.dev>
In-Reply-To: <515825@nixpkgs.nixlore.dev>
References: <515825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515825#pullrequestreview-5327205692
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR seems good to me. I would just ask you to split this in two commits as following:

1. commit that just adds you as a maintainer with message `maintainers: add Myxogastria0808`
2. commit that adds elm-watch with message `elmPackages.elm-watch: init at 1.2.6`

I know it's a bit pedantic but many commiters don't like if we batch these two together because according to guidelines these should be separate commits following its own commit message rules.

Once this is done we can merge this.
