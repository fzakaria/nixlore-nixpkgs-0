From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] continuwuity: 26.7.3 -> 26.8.1
Date: Thu, 27 Aug 2026 17:58:38 +0000
Message-ID: <555570.c5443139542@nixpkgs.nixlore.dev>
In-Reply-To: <555570@nixpkgs.nixlore.dev>
References: <555570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555570#issuecomment-5443139542
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I finally got hold of a maintainer (my mistake, I was away), and talked about the severity of this security issue that is theoretically still there. In my honest opinion, the severity is low enough for us to not care too much. Given the fact that it'd take a huge, unreviewable ~~patch~~ mess that backports [this pr](https://forgejo.ellis.link/continuwuation/continuwuity/pulls/1656) to nixpkgs' already patched version of 0.5.10, or multiple breaking changes, doing so would probably do more harm than good, if such a change even ever lands. Technically it's feasible (and would not even be that time costly, even while I am still away), but I'm not convinced this would land before the 26.05 branch starts to become deprecated anyway.
