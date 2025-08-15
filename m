From: "juliusrickert" <juliusrickert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.streamLayeredImage: fix enableFakechroot
Date: Fri, 15 Aug 2025 08:52:34 +0000
Message-ID: <429601.c3190986125@nixpkgs.nixlore.dev>
In-Reply-To: <429601@nixpkgs.nixlore.dev>
References: <429601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429601#issuecomment-3190986125
X-GitHub-Login: juliusrickert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you very much for your efforts, @terlar.
I can confirm that this patch solves the build regressions I described on the [PR to `master`](https://github.com/NixOS/nixpkgs/pull/422427#issuecomment-3106818007).

I'm curious to know how you made out the PR/commit that introduced the regression. I tried throwing `git bisect` at the problem, but I didn't get to the source.
